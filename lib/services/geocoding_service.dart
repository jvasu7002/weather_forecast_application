import 'dart:convert';

import '../core/constants/api_constants.dart';
import '../core/network/api_client.dart';
import '../core/network/api_exception.dart';
import '../models/city.dart';

/// Searches for cities using the Open-Meteo geocoding API.
class GeocodingService {
  GeocodingService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;

  /// Searches for places matching [query] and returns up to
  /// [ApiConstants.geocodingCount] cities.
  ///
  /// Returns an empty list when the query is blank or no matches are found.
  /// Throws an [ApiException] on network, timeout or server errors.
  Future<List<City>> searchCity(String query) async {
    final name = query.trim();
    if (name.isEmpty) {
      return const [];
    }

    final url = '${ApiConstants.geocodingBaseUrl}'
        '?name=${Uri.encodeComponent(name)}'
        '&count=${ApiConstants.geocodingCount}'
        '&language=en&format=json';

    final body = await _apiClient.get(url);
    final json = _decode(body);
    final results = json['results'];

    if (results is! List) {
      return const [];
    }

    return results
        .whereType<Map>()
        .map((element) => City.fromJson(Map<String, dynamic>.from(element)))
        .toList(growable: false);
  }

  Map<String, dynamic> _decode(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map) {
        return Map<String, dynamic>.from(decoded);
      }
      return const {};
    } on FormatException {
      throw ApiException(
        message: 'Received an invalid response from the server.',
        kind: ApiExceptionKind.parse,
      );
    } catch (_) {
      return const {};
    }
  }

  void dispose() => _apiClient.dispose();
}
