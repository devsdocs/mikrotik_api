/// Fluent builder for RouterOS API query words (used with the `print` command).
///
/// Query words filter the items returned. They are evaluated as a boolean
/// stack from top to bottom.
///
/// Example:
/// ```dart
/// final q = QueryBuilder()
///   .equals('type', 'ether')
///   .or(QueryBuilder().equals('type', 'vlan'))
///   .build();
/// // Produces: ['type=ether', 'type=vlan', '#|']
/// ```
class QueryBuilder {
  final List<String> _parts = [];

  /// Pushes `true` when [property] equals [value].
  QueryBuilder equals(String property, String value) {
    _parts.add('=$property=$value');
    return this;
  }

  /// Pushes `true` when [property] is less than [value].
  QueryBuilder lessThan(String property, String value) {
    _parts.add('<?$property=$value');
    return this;
  }

  /// Pushes `true` when [property] is greater than [value].
  QueryBuilder greaterThan(String property, String value) {
    _parts.add('>?$property=$value');
    return this;
  }

  /// Pushes `true` when the item **has** [property] set.
  QueryBuilder has(String property) {
    _parts.add(property);
    return this;
  }

  /// Pushes `true` when the item **does not have** [property] set.
  QueryBuilder hasNot(String property) {
    _parts.add('-$property');
    return this;
  }

  /// Appends all query parts from [other], then adds a `#|` (logical OR).
  ///
  /// Combined usage:
  /// ```dart
  /// QueryBuilder()
  ///   .equals('type', 'ether')
  ///   .or(QueryBuilder().equals('type', 'vlan'))
  /// ```
  QueryBuilder or(QueryBuilder other) {
    _parts.addAll(other._parts);
    _parts.add('#|');
    return this;
  }

  /// Appends all query parts from [other], then adds a `#&` (logical AND).
  QueryBuilder and(QueryBuilder other) {
    _parts.addAll(other._parts);
    _parts.add('#&');
    return this;
  }

  /// Adds a logical NOT to the top of the stack.
  QueryBuilder not() {
    _parts.add('#!');
    return this;
  }

  /// Builds the list of raw query word strings (without the leading `?`).
  ///
  /// These are passed to [BinaryClient.call] as [queries], or to the REST API
  /// [post] endpoint as `{'.query': [...]}`.
  List<String> build() => List.unmodifiable(_parts);

  /// Builds the query as a REST `{'.query': [...]}` map entry.
  Map<String, dynamic> toRestParam() => {'.query': build()};
}
