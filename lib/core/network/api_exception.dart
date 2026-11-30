/// Categorises the failures that can occur while talking to the REST APIs.
enum ApiExceptionKind {
  /// No network connection available.
  network,

  /// The request exceeded the allotted time.
  timeout,

  /// The requested resource returned a 404.
  notFound,

  /// The server answered with an unexpected status code.
  server,

  /// The server response could not be parsed.
  parse,

  /// The API answered but contained no usable data.
  empty,

  /// The request URL was malformed.
  invalidUrl,

  /// Any other failure.
  unknown,
}

/// A user-friendly exception raised by the API services.
///
/// Services translate low-level HTTP failures into [ApiException]s carrying a
/// human readable message so the UI layer can display it directly.
class ApiException implements Exception {
  const ApiException(this.message, {required this.kind});

  /// A message safe to show to the user.
  final String message;

  /// The category of the failure.
  final ApiExceptionKind kind;

  @override
  String toString() => 'ApiException(${kind.name}): $message';
}
