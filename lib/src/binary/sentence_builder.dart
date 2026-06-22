import 'dart:convert';
import 'dart:typed_data';
import 'word_codec.dart';

/// Builds a complete RouterOS binary sentence (sequence of length-prefixed
/// words followed by a zero-length terminator) ready to be written to a
/// [Socket].
///
/// Example:
/// ```dart
/// final bytes = SentenceBuilder()
///   .addCommand('/ip/address/print')
///   .addQuery('dynamic', '=', 'true')
///   .addProplist(['address', 'interface'])
///   .build();
/// ```
class SentenceBuilder {
  final List<String> _words = [];

  /// Adds the command word (first word of the sentence).
  ///
  /// The [command] should begin with `/`, e.g. `/ip/address/print`.
  SentenceBuilder addCommand(String command) {
    _words.add(command);
    return this;
  }

  /// Adds an attribute word in the form `=name=value`.
  SentenceBuilder addAttribute(String name, String value) {
    _words.add('=$name=$value');
    return this;
  }

  /// Adds an API attribute word in the form `.name=value` (e.g. `.tag=1`).
  SentenceBuilder addApiAttribute(String name, String value) {
    _words.add('.$name=$value');
    return this;
  }

  /// Adds a `.tag` API attribute word.
  SentenceBuilder addTag(int tag) => addApiAttribute('tag', '$tag');

  /// Adds a `.proplist` API attribute word with [props] joined by commas.
  SentenceBuilder addProplist(List<String> props) {
    if (props.isNotEmpty) {
      _words.add('.proplist=${props.join(',')}');
    }
    return this;
  }

  /// Adds a query word for the print command.
  ///
  /// [op] can be `=`, `<`, `>`, or empty for existence check (`?name`).
  /// To negate, prefix [name] with `-` (e.g. `?-disabled`).
  SentenceBuilder addQuery(String name, [String op = '=', String? value]) {
    if (op.isEmpty) {
      _words.add('?$name');
    } else {
      _words.add('?$op$name=${value ?? ''}');
    }
    return this;
  }

  /// Adds a raw query operation word, e.g. `?#|`.
  SentenceBuilder addQueryOp(String op) {
    _words.add('?#$op');
    return this;
  }

  /// Adds a fully formed raw word directly (e.g. a pre-encoded query word).
  SentenceBuilder addRaw(String word) {
    _words.add(word);
    return this;
  }

  /// Returns a copy of the current word list (without the terminator).
  List<String> get words => List.unmodifiable(_words);

  /// Encodes all words + zero-length terminator into a [Uint8List].
  Uint8List build() {
    final buf = BytesBuilder(copy: false);
    for (final word in _words) {
      final encoded = utf8.encode(word);
      buf.add(WordCodec.encodeLength(encoded.length));
      buf.add(encoded);
    }
    // zero-length terminator
    buf.addByte(0x00);
    return buf.toBytes();
  }
}
