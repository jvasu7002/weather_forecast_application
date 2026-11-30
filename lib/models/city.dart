/// A city returned by the Open-Meteo geocoding API.
class City {
  const City({
    required this.id,
    required this.name,
    required this.country,
    required this.latitude,
    required this.longitude,
    this.countryCode,
    this.admin1,
    this.timezone,
    this.elevation,
  });

  /// Open-Meteo internal identifier for the place.
  final int? id;

  /// The city name as returned by the API.
  final String name;

  /// The country name as returned by the API.
  final String country;

  /// ISO country code, e.g. `IN`.
  final String? countryCode;

  /// First level administrative area (state / region), when available.
  final String? admin1;

  /// Latitude in decimal degrees.
  final double latitude;

  /// Longitude in decimal degrees.
  final double longitude;

  /// IANA timezone name, e.g. `Asia/Kolkata`.
  final String? timezone;

  /// Elevation in metres, when available.
  final double? elevation;

  /// Builds a [City] from a geocoding API result object.
  ///
  /// All fields are parsed defensively so a missing or unexpected value never
  /// throws.
  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String? ?? '',
      country: json['country'] as String? ?? '',
      countryCode: json['country_code'] as String?,
      admin1: json['admin1'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      timezone: json['timezone'] as String?,
      elevation: (json['elevation'] as num?)?.toDouble(),
    );
  }

  /// A readable name for the city, including the administrative area when it
  /// differs from the city name.
  String get displayName {
    final admin = admin1;
    if (admin != null &&
        admin.isNotEmpty &&
        admin.toLowerCase() != name.toLowerCase()) {
      return '$name, $admin';
    }
    return name;
  }

  /// A short label combining the city and its country.
  String get locationLabel {
    if (country.isEmpty) {
      return displayName;
    }
    return '$displayName, $country';
  }
}
