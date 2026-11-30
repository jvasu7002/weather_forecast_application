import 'dart:async';

import 'package:http/http.dart' as http;

import 'api_exception.dart';

/// A thin wrapper around [http.Client] that centralises timeout handling and
/// translates low-level errors into [ApiException]s.
///
/// Both a connection/read timeout on the client and a total request timeout are
/// enforced so slow or unreachable endpoints never hang the UI indefinitely.
class ApiClient {
  ApiClient({http.Client? client}) : _client = client ?? _createClient();

  final http.Client _client;

  static const Duration _connectionTimeout = Duration(seconds: 15);
  static const Duration _readTimeout = Duration(seconds: 15);
  static const Duration _requestTimeout = Duration(seconds: 20);

  static http.Client _createClient() {
    return http.Client(
      connectionTimeout: _connectionTimeout,
      readTimeout: _readTimeout,
    );
  }

  /// Performs a GET request and returns the response body on success.
  ///
  /// Throws an [ApiException] for any non-200 response, a network error or a
  /// timeout.
  Future<String> get(String url) async {
    final uri = _parseUri(url);

    try {
      final response = await _client.get(uri).timeout(_requestTimeout);
      final status = response.statusCode;

      if (status == 200) {
        return response.body;
      }

      if (status == 404) {
        throw ApiException(
          message: 'The requested resource was not found.',
          kind: ApiExceptionKind.notFound,
        );
      }

      throw ApiException(
        message: 'The server responded with status $status.',
        kind: ApiExceptionKind.server,
      );
    } on TimeoutException {
      throw ApiException(
        message: 'The request timed out. Please try again.',
        kind: ApiExceptionKind.timeout,
      );
    } on ApiException {
      rethrow;
    } catch (_) {
      throw ApiException(
        message:
            'No internet connection. Please check your network and try again.',
        kind: ApiExceptionKind.network,
      );
    }
  }

  Uri _parseUri(String url) {
    try {
      return Uri.parse(url);
    } on FormatException {
      throw ApiException(
        message: 'Invalid request URL.',
        kind: ApiExceptionKind.invalidUrl,
      );
    }
  }

  /// Releases the underlying HTTP client resources.
  void dispose() => _client.close();
}
