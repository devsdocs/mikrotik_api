/// RouterOS REST API Dart code generator.
///
/// Reads a RouterOS OpenAPI 3.0 JSON schema (from a local file or a URL like
/// https://tikoci.github.io/restraml/7.23.1/extra/openapi.json) and emits one
/// typed Dart file per OpenAPI tag into [outputDir].
///
/// Usage:
///   dart run tool/generate.dart [schema_url_or_path] [output_dir]
///
/// Defaults:
///   schema  : https://tikoci.github.io/restraml/7.23.1/extra/openapi.json
///   output  : lib/src/generated/
///
/// Example:
///   dart run tool/generate.dart
///   dart run tool/generate.dart ./openapi.json lib/src/generated/
library;

import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

// ── Entry point ──────────────────────────────────────────────────────────────

Future<void> main(List<String> args) async {
  final schemaSource = args.isNotEmpty
      ? args[0]
      : 'https://tikoci.github.io/restraml/7.23.1/extra/openapi.json';
  final outputDir = args.length > 1 ? args[1] : 'lib/src/generated';

  stderr.writeln('📥  Loading schema from: $schemaSource');
  final json = await _loadSchema(schemaSource);

  stderr.writeln('🔍  Parsing OpenAPI spec...');
  final spec = OpenApiSpec.fromJson(json);
  stderr.writeln(
    '    Version : ${spec.info['version']}\n'
    '    Paths   : ${spec.paths.length}\n'
    '    Tags    : ${spec.tags.join(', ')}',
  );

  final generator = DartGenerator(spec);
  final files = generator.generate();

  final dir = Directory(outputDir);
  if (!dir.existsSync()) dir.createSync();

  for (final file in dir.listSync(recursive: true)) {
    file.deleteSync();
  }

  for (final entry in files.entries) {
    final file = File('$outputDir/${entry.key}');
    file.writeAsStringSync(entry.value);
    stderr.writeln('✅  ${file.path}');
  }

  // Write a barrel file.
  final barrel = _buildBarrel(files.keys.toList());
  File('$outputDir/endpoints.dart').writeAsStringSync(barrel);
  stderr.writeln('✅  $outputDir/endpoints.dart');

  stderr.writeln('\nDone. Generated ${files.length + 1} files.');
}

// ── Schema loader ─────────────────────────────────────────────────────────────

Future<Map<String, dynamic>> _loadSchema(String source) async {
  String content;
  if (source.startsWith('http://') || source.startsWith('https://')) {
    // Try to extract version like "7.23.1" from the URL, otherwise fallback to a safe hash or "default"
    final versionMatch = RegExp(
      r'/(\d+\.\d+(?:\.\d+)?(?:-[a-zA-Z0-9.]+)?)/',
    ).firstMatch(source);
    final versionStr = versionMatch != null
        ? versionMatch.group(1)!
        : source.hashCode.abs().toString();

    final cacheFile = File('tool/download/openapi_$versionStr.json');
    if (cacheFile.existsSync()) {
      stderr.writeln('📂  Using cached schema from: ${cacheFile.path}');
      content = cacheFile.readAsStringSync();
    } else {
      stderr.writeln('🌐  Downloading schema (version $versionStr)...');
      final resp = await http.get(Uri.parse(source));
      if (resp.statusCode != 200) {
        throw Exception('HTTP ${resp.statusCode} fetching $source');
      }
      content = resp.body;
      cacheFile.parent.createSync(recursive: true);
      cacheFile.writeAsStringSync(content);
      stderr.writeln('💾  Saved schema to: ${cacheFile.path}');
    }
  } else {
    content = File(source).readAsStringSync();
  }
  return jsonDecode(content) as Map<String, dynamic>;
}

// ── OpenAPI model ─────────────────────────────────────────────────────────────

class OpenApiSpec {
  final Map<String, dynamic> info;
  final List<PathItem> paths;
  final Set<String> tags;

  OpenApiSpec({required this.info, required this.paths, required this.tags});

  factory OpenApiSpec.fromJson(Map<String, dynamic> json) {
    final rawPaths = (json['paths'] as Map<String, dynamic>?) ?? {};
    final items = <PathItem>[];
    final allTags = <String>{};

    for (final entry in rawPaths.entries) {
      final pathStr = entry.key;
      final methods = entry.value as Map<String, dynamic>;
      for (final mEntry in methods.entries) {
        final method = mEntry.key;
        // Skip path-level keys (parameters, summary, description, etc.)
        if (!const {'get', 'put', 'post', 'patch', 'delete'}.contains(method)) {
          continue;
        }
        final op = mEntry.value as Map<String, dynamic>;
        final tags = (op['tags'] as List?)?.cast<String>() ?? ['root'];
        allTags.addAll(tags);
        items.add(
          PathItem(
            path: pathStr,
            method: method,
            operationId: op['operationId']?.toString() ?? '',
            summary: op['summary']?.toString() ?? '',
            tags: tags,
            parameters: _parseParameters(op),
            requestBody: _parseRequestBody(op),
            externalDocs: op['externalDocs'] as Map<String, dynamic>?,
          ),
        );
      }
    }
    return OpenApiSpec(
      info: (json['info'] as Map<String, dynamic>?) ?? {},
      paths: items,
      tags: allTags,
    );
  }

  static List<ApiParameter> _parseParameters(Map<String, dynamic> op) {
    final raw = (op['parameters'] as List?)?.cast<Map<String, dynamic>>() ?? [];
    return raw.map(ApiParameter.fromJson).toList();
  }

  static List<ApiField> _parseRequestBody(Map<String, dynamic> op) {
    final rb = op['requestBody'] as Map<String, dynamic>?;
    if (rb == null) return [];
    final content = rb['content'] as Map<String, dynamic>?;
    final appJson = content?['application/json'] as Map<String, dynamic>?;
    final schema = appJson?['schema'] as Map<String, dynamic>?;
    if (schema == null) return [];
    return _extractFields(schema);
  }

  /// Recursively extract named fields from an OpenAPI schema (allOf, object).
  static List<ApiField> _extractFields(Map<String, dynamic> schema) {
    final fields = <ApiField>[];
    // allOf: combine all sub-schemas
    final allOf = (schema['allOf'] as List?)?.cast<Map<String, dynamic>>();
    if (allOf != null) {
      for (final sub in allOf) {
        if (sub['\$ref'] != null) continue; // skip $ref (QueryOptions etc.)
        fields.addAll(_extractFields(sub));
      }
    }
    // direct properties
    final props = (schema['properties'] as Map<String, dynamic>?);
    if (props != null) {
      for (final pEntry in props.entries) {
        final pSchema = pEntry.value as Map<String, dynamic>;
        final enums = (pSchema['enum'] as List?)?.cast<String>();
        fields.add(
          ApiField(
            name: pEntry.key,
            type: pSchema['type']?.toString() ?? 'string',
            format: pSchema['format']?.toString(),
            description: pSchema['description']?.toString(),
            enumValues: enums,
          ),
        );
      }
    }
    return fields;
  }
}

class PathItem {
  final String path;
  final String method; // get, put, post, patch, delete
  final String operationId;
  final String summary;
  final List<String> tags;
  final List<ApiParameter> parameters;
  final List<ApiField> requestBody;
  final Map<String, dynamic>? externalDocs;

  PathItem({
    required this.path,
    required this.method,
    required this.operationId,
    required this.summary,
    required this.tags,
    required this.parameters,
    required this.requestBody,
    this.externalDocs,
  });

  bool get hasIdParam =>
      path.contains('{id}') ||
      parameters.any(
        (p) => p.name == 'id' || p.ref == '#/components/parameters/itemId',
      );
}

class ApiParameter {
  final String name;
  final String location; // query, path, header
  final bool required;
  final String? description;
  final String? ref;

  ApiParameter({
    required this.name,
    required this.location,
    required this.required,
    this.description,
    this.ref,
  });

  factory ApiParameter.fromJson(Map<String, dynamic> j) {
    return ApiParameter(
      name: j['name']?.toString() ?? '',
      location: j['in']?.toString() ?? 'query',
      required: j['required'] == true,
      description: j['description']?.toString(),
      ref: j['\$ref']?.toString(),
    );
  }
}

class ApiField {
  final String name;
  final String type;
  final String? format;
  final String? description;
  final List<String>? enumValues;

  ApiField({
    required this.name,
    required this.type,
    this.format,
    this.description,
    this.enumValues,
  });
}

// ── Dart code generator ───────────────────────────────────────────────────────

class DartGenerator {
  final OpenApiSpec spec;

  DartGenerator(this.spec);

  /// Returns a map of `filename → dart_source`.
  Map<String, String> generate() {
    final files = <String, String>{};

    for (final tag in spec.tags) {
      final tagPaths = spec.paths.where((p) => p.tags.contains(tag)).toList();
      if (tagPaths.isEmpty) continue;

      final fileName = '${_tagToFileName(tag)}.dart';
      files[fileName] = _generateTagFile(tag, tagPaths);
    }
    return files;
  }

  // ── Per-tag file ────────────────────────────────────────────────────────────

  String _generateTagFile(String tag, List<PathItem> paths) {
    final className = _tagToClassName(tag);
    final sb = StringBuffer();

    final version = spec.info['version'] ?? 'unknown';
    sb.writeln(_fileHeader(tag, version));

    // Collect all unique menu groups within this tag (e.g. /ip/address → IpAddress).
    // Group paths by their "menu" (everything up to the first {id} or action verb).
    final groups = _groupByMenu(paths);

    for (final group in groups.entries) {
      final menuPath = group.key;
      final menuPaths = group.value;
      final menuClass = _pathToClassName(menuPath);
      _generateMenuClass(sb, menuClass, menuPath, menuPaths);
      sb.writeln();
    }

    // Top-level tag facade that exposes all menu groups.
    sb.writeln('/// Typed access to all `/$tag/…` RouterOS REST endpoints.');
    sb.writeln('///');
    sb.writeln('/// ```dart');
    sb.writeln('/// final ros = $className(client);');
    for (final g in groups.keys.take(2)) {
      sb.writeln('/// ros.${_pathToAccessor(g)}.list();');
    }
    sb.writeln('/// ```');
    sb.writeln('class $className {');
    sb.writeln('  final MikrotikClient _client;');
    sb.writeln('  $className(this._client);');
    sb.writeln();
    for (final g in groups.entries) {
      final accessor = _pathToAccessor(g.key);
      final menuClass = '${_pathToClassName(g.key)}Endpoint';
      sb.writeln('  /// `${g.key}` menu endpoints.');
      sb.writeln('  late final $menuClass $accessor = $menuClass(_client);');
    }
    sb.writeln('}');

    return sb.toString();
  }

  // ── Menu-level class (e.g. IpAddressEndpoint) ──────────────────────────────

  void _generateMenuClass(
    StringBuffer sb,
    String className,
    String menuPath,
    List<PathItem> paths,
  ) {
    // Doc-comment
    sb.writeln('/// Typed endpoints for `$menuPath`.');
    final docs = paths.map((p) => p.externalDocs).whereType<Map>().firstOrNull;
    if (docs != null) {
      sb.writeln('///');
      sb.writeln(
        '/// See: [${_escapeDoc(docs['description']?.toString() ?? '')}](${docs['url']})',
      );
    }
    sb.writeln('class ${className}Endpoint {');
    sb.writeln('  final MikrotikClient _client;');
    sb.writeln('  const ${className}Endpoint(this._client);');
    sb.writeln();

    // Collect operations
    final listOp = paths
        .where((p) => p.method == 'get' && !p.hasIdParam)
        .firstOrNull;
    final getOp = paths
        .where((p) => p.method == 'get' && p.hasIdParam)
        .firstOrNull;
    final putOp = paths.where((p) => p.method == 'put').firstOrNull;
    final patchOp = paths.where((p) => p.method == 'patch').firstOrNull;
    final deleteOp = paths.where((p) => p.method == 'delete').firstOrNull;
    final postOps = paths.where((p) => p.method == 'post').toList();

    // list()
    if (listOp != null) {
      _generateListMethod(sb, listOp);
    }

    // get(id)
    if (getOp != null) {
      _generateGetMethod(sb, getOp);
    }

    // add()
    if (putOp != null) {
      _generateAddMethod(sb, putOp);
    }

    // set(id, ...)
    if (patchOp != null) {
      _generateSetMethod(sb, patchOp);
    }

    // remove(id)
    if (deleteOp != null) {
      _generateRemoveMethod(sb, deleteOp);
    }

    // POST commands (print, enable, disable, etc.)
    for (final op in postOps) {
      _generatePostCommandMethod(sb, op, menuPath);
    }

    sb.writeln('}');
  }

  // ── Individual method generators ──────────────────────────────────────────

  void _generateListMethod(StringBuffer sb, PathItem op) {
    final params = op.parameters.where((p) => p.name != '.proplist').toList();
    sb.writeln('  /// Lists all records from `${op.path}`.');
    sb.writeln('  ///');
    sb.writeln('  /// Equivalent to `GET ${op.path}`.');
    sb.writeln('  Future<List<Map<String, String>>> list({');
    sb.writeln('    Map<String, String> filter = const {},');
    sb.writeln('    List<String> proplist = const [],');
    for (final p in params.where(
      (p) => p.name.isNotEmpty && !p.name.startsWith('.'),
    )) {
      final doc = p.description != null
          ? '    /// ${_escapeDoc(p.description!)}\n'
          : '';
      sb.write(doc);
      sb.writeln('    String? ${_dartName(p.name)},');
    }
    sb.writeln('  }) {');
    sb.writeln('    final f = <String, String>{...filter};');
    for (final p in params.where(
      (p) => p.name.isNotEmpty && !p.name.startsWith('.'),
    )) {
      final dn = _dartName(p.name);
      sb.writeln('    if ($dn != null) f[\'${p.name}\'] = $dn;');
    }
    sb.writeln(
      '    return _client.print(\'${op.path}\', filter: f, proplist: proplist);',
    );
    sb.writeln('  }');
    sb.writeln();
  }

  void _generateGetMethod(StringBuffer sb, PathItem op) {
    final basePath = op.path.replaceAll(RegExp(r'/\{id\}$'), '');
    sb.writeln('  /// Gets a single record by [itemId] from `${op.path}`.');
    sb.writeln('  Future<Map<String, String>?> get(String itemId, {');
    sb.writeln('    List<String> proplist = const [],');
    sb.writeln('  }) {');
    sb.writeln(
      '    return _client.get(\'$basePath\', itemId, proplist: proplist);',
    );
    sb.writeln('  }');
    sb.writeln();
  }

  void _generateAddMethod(StringBuffer sb, PathItem op) {
    final fields = op.requestBody
        .where((f) => !_isQueryOption(f.name))
        .toList();
    sb.writeln('  /// Creates a new record at `${op.path}`.');
    sb.writeln('  ///');
    sb.writeln('  /// Returns the created record.');
    sb.writeln('  Future<String?> add({');
    for (final f in fields) {
      _writeFieldParam(sb, f);
    }
    sb.writeln('    Map<String, String> extra = const {},');
    sb.writeln('  }) {');
    sb.writeln('    return _client.add(\'${op.path}\', <String, String>{');
    for (final f in fields) {
      final dn = _dartName(f.name);
      sb.writeln('      \'${f.name}\': ?$dn,');
    }
    sb.writeln('      ...extra,');
    sb.writeln('    });');
    sb.writeln('  }');
    sb.writeln();
  }

  void _generateSetMethod(StringBuffer sb, PathItem op) {
    final fields = op.requestBody
        .where((f) => !_isQueryOption(f.name))
        .toList();
    final basePath = op.path.replaceAll(RegExp(r'/\{id\}$'), '');
    sb.writeln('  /// Updates the record with [itemId] at `$basePath/{id}`.');
    sb.writeln('  ///');
    sb.writeln('  /// Returns the updated record.');
    sb.writeln('  Future<void> set(String itemId, {');
    for (final f in fields) {
      _writeFieldParam(sb, f);
    }
    sb.writeln('    Map<String, String> extra = const {},');
    sb.writeln('  }) {');
    sb.writeln(
      '    return _client.set(\'$basePath\', itemId, <String, String>{',
    );
    for (final f in fields) {
      final dn = _dartName(f.name);
      sb.writeln('      \'${f.name}\': ?$dn,');
    }
    sb.writeln('      ...extra,');
    sb.writeln('    });');
    sb.writeln('  }');
    sb.writeln();
  }

  void _generateRemoveMethod(StringBuffer sb, PathItem op) {
    final basePath = op.path.replaceAll(RegExp(r'/\{id\}$'), '');
    sb.writeln('  /// Removes the record with [itemId] from `$basePath`.');
    sb.writeln('  Future<void> remove(String itemId) {');
    sb.writeln('    return _client.remove(\'$basePath\', itemId);');
    sb.writeln('  }');
    sb.writeln();
  }

  void _generatePostCommandMethod(
    StringBuffer sb,
    PathItem op,
    String menuPath,
  ) {
    // Infer method name from the path suffix (e.g. /ip/address/enable → enable).
    final suffix = op.path.substring(menuPath.length);
    final action = suffix.replaceAll('/', '').trim();
    if (action.isEmpty) {
      return; // bare POST on menu — skip (print handled below)
    }

    final dartMethod = _dartName(action);
    final fields = op.requestBody
        .where((f) => !_isQueryOption(f.name))
        .toList();

    sb.writeln('  /// Calls `POST ${op.path}` — ${op.summary}.');
    if (op.externalDocs != null) {
      sb.writeln('  ///');
      sb.writeln(
        '  /// See: [${_escapeDoc(op.externalDocs!['description']?.toString() ?? '')}](${op.externalDocs!['url']})',
      );
    }
    if (fields.isNotEmpty) {
      sb.writeln('  Future<RosResponse> $dartMethod({');
      for (final f in fields) {
        _writeFieldParam(sb, f);
      }
      sb.writeln('    Map<String, String> extra = const {},');
      sb.writeln('  }) {');
      sb.writeln(
        '    return _client.command(\'${op.path}\', params: <String, String>{',
      );
      for (final f in fields) {
        final dn = _dartName(f.name);
        sb.writeln('      \'${f.name}\': ?$dn,');
      }
      sb.writeln('      ...extra,');
      sb.writeln('    });');
    } else {
      sb.writeln(
        '  Future<RosResponse> $dartMethod([Map<String, String> params = const {}]) {',
      );
      sb.writeln('    return _client.command(\'${op.path}\', params: params);');
    }
    sb.writeln('  }');
    sb.writeln();
  }

  void _writeFieldParam(StringBuffer sb, ApiField f) {
    final dn = _dartName(f.name);
    if (f.description != null) {
      sb.writeln('    /// ${_escapeDoc(f.description!)}');
    }
    if (f.enumValues != null && f.enumValues!.isNotEmpty) {
      final enumList = f.enumValues!.take(5).map((e) => "'$e'").join(', ');
      sb.writeln(
        '    /// Allowed: ${_escapeDoc(enumList)}${f.enumValues!.length > 5 ? ', …' : ''}',
      );
    }
    sb.writeln('    String? $dn,');
  }

  // ── Grouping ───────────────────────────────────────────────────────────────

  /// Groups paths by their top-level menu (stripping /{id} and action verbs).
  Map<String, List<PathItem>> _groupByMenu(List<PathItem> paths) {
    final map = <String, List<PathItem>>{};
    for (final p in paths) {
      final menu = _menuOf(p.path);
      (map[menu] ??= []).add(p);
    }
    // Sort for stable output
    return Map.fromEntries(
      map.entries.toList()..sort((a, b) => a.key.compareTo(b.key)),
    );
  }

  /// Extracts the "menu" root of a path — everything before any `{id}` or
  /// known action verb.
  ///
  /// /ip/address            → /ip/address
  /// /ip/address/{id}       → /ip/address
  /// /ip/address/print      → /ip/address
  /// /ip/address/enable     → /ip/address
  String _menuOf(String path) {
    const actions = {
      'print',
      'add',
      'remove',
      'set',
      'enable',
      'disable',
      'comment',
      'export',
      'find',
      'edit',
      'reset',
      'move',
      'get',
      'unset',
      'cleanup',
      'monitor',
      'run',
      'restart',
      'update',
      'start',
      'stop',
      'cancel',
      'install',
      'upgrade',
      'revert',
      'check',
      'apply',
      'generate',
      'setup',
      'renew',
      'release',
      'acquire',
      'refresh',
      'scan',
      'listen',
      'dump',
      'backup',
      'restore',
      'connect',
      'disconnect',
      'join',
      'leave',
      'flush',
      'resolve',
    };

    final parts = path.split('/').where((s) => s.isNotEmpty).toList();
    final result = <String>[];
    for (final part in parts) {
      if (part == '{id}') break;
      // Only treat as action if we already have at least one menu segment.
      if (result.isNotEmpty && actions.contains(part)) break;
      result.add(part);
    }
    return '/${result.join('/')}';
  }

  // ── Naming helpers ─────────────────────────────────────────────────────────

  String _escapeDoc(String text) {
    return text.replaceAll('<', '&lt;').replaceAll('>', '&gt;');
  }

  String _tagToFileName(String tag) => tag.replaceAll('-', '_').toLowerCase();

  String _tagToClassName(String tag) => _toPascalCase(tag);

  String _pathToClassName(String path) {
    final parts = path.split('/').where((s) => s.isNotEmpty);
    if (parts.isEmpty) return 'Root';
    return parts.map(_toPascalCase).join();
  }

  String _pathToAccessor(String path) {
    final parts = path.split('/').where((s) => s.isNotEmpty).toList();
    if (parts.isEmpty) return 'root';
    final first = _toCamelCase(parts.first);
    final rest = parts.skip(1).map(_toPascalCase).join();
    var result = '$first$rest';
    // Escape reserved words for accessor names too.
    if (_reserved.contains(result)) result = '$result\$';
    return result;
  }

  String _toCamelCase(String s) {
    if (s.isEmpty) return s;
    final pascal = _toPascalCase(s);
    return '${pascal[0].toLowerCase()}${pascal.substring(1)}';
  }

  String _toPascalCase(String s) {
    if (s.isEmpty) return s;
    return s
        .split(RegExp(r'[-_]'))
        .map((w) => w.isEmpty ? '' : '${w[0].toUpperCase()}${w.substring(1)}')
        .join();
  }

  /// Dart reserved words / built-in identifiers that cannot be used as
  /// parameter names.
  static const _reserved = <String>{
    'abstract',
    'as',
    'assert',
    'async',
    'await',
    'break',
    'case',
    'catch',
    'class',
    'const',
    'continue',
    'covariant',
    'default',
    'deferred',
    'do',
    'dynamic',
    'else',
    'enum',
    'export',
    'extends',
    'extension',
    'external',
    'factory',
    'false',
    'final',
    'finally',
    'for',
    'Function',
    'get',
    'hide',
    'if',
    'implements',
    'import',
    'in',
    'interface',
    'is',
    'late',
    'library',
    'mixin',
    'new',
    'null',
    'on',
    'operator',
    'part',
    'required',
    'rethrow',
    'return',
    'sealed',
    'set',
    'show',
    'static',
    'super',
    'switch',
    'sync',
    'this',
    'throw',
    'true',
    'try',
    'typedef',
    'var',
    'void',
    'when',
    'while',
    'with',
    'yield',
  };

  /// Converts a RouterOS kebab-case field name to a Dart camelCase identifier.
  ///
  /// Also escapes Dart reserved words by appending a trailing `$` and prefixes
  /// digit-leading identifiers with `n`.
  String _dartName(String name) {
    // Strip leading dots (e.g. `.id` → `id`)
    var clean = name.startsWith('.') ? name.substring(1) : name;
    final parts = clean
        .split(RegExp(r'[^a-zA-Z0-9]'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return clean;
    var result =
        parts.first.toLowerCase() +
        parts
            .skip(1)
            .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
            .join();
    // Dart identifiers can't start with a digit.
    if (result.isNotEmpty && RegExp(r'^[0-9]').hasMatch(result)) {
      result = 'n$result';
    }
    if (_reserved.contains(result)) result = '$result\$';
    return result;
  }

  bool _isQueryOption(String name) =>
      name == '.query' || name == '.proplist' || name == '.tag';

  // ── File boilerplate ───────────────────────────────────────────────────────

  String _fileHeader(String tag, String version) =>
      '''
/// GENERATED CODE — DO NOT EDIT BY HAND
/// Generator : tool/generate.dart
/// Schema    : RouterOS OpenAPI $version
/// Tag       : $tag
///
/// Regenerate with:
///   dart run tool/generate.dart

// ignore_for_file: lines_longer_than_80_chars, unused_field, unused_import
library;

import '../mikrotik_client.dart';
import '../models/ros_response.dart';

''';
}

// ── Barrel file ───────────────────────────────────────────────────────────────

String _buildBarrel(List<String> fileNames) {
  final sb = StringBuffer();
  sb.writeln('// GENERATED CODE — DO NOT EDIT BY HAND');
  sb.writeln('// Barrel export for all generated endpoint files.');
  sb.writeln();
  for (final name in fileNames..sort()) {
    sb.writeln("export '$name';");
  }
  return sb.toString();
}
