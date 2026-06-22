/// Thrown when the RouterOS API returns a `!trap` sentence or an HTTP error.
class RosApiException implements Exception {
  /// Short description of the error.
  final String message;

  /// Numeric error category (binary API: 0–7; REST API: HTTP status code).
  final int? category;

  /// Optional additional detail provided by the router.
  final String? detail;

  const RosApiException(this.message, {this.category, this.detail});

  @override
  String toString() {
    final parts = <String>['RosApiException: $message'];
    if (category != null) parts.add('category=$category');
    if (detail != null) parts.add('detail=$detail');
    return parts.join(', ');
  }
}

/// Thrown when the connection to the router fails or is lost.
class RosConnectionException implements Exception {
  final String message;
  final Object? cause;

  const RosConnectionException(this.message, {this.cause});

  @override
  String toString() =>
      'RosConnectionException: $message'
      '${cause != null ? ' (cause: $cause)' : ''}';
}

/// Thrown when authentication fails.
class RosAuthException implements Exception {
  final String message;

  const RosAuthException(this.message);

  @override
  String toString() => 'RosAuthException: $message';
}
