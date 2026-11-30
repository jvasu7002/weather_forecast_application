import 'package:flutter/material.dart';

import '../core/network/api_exception.dart';
import '../models/city.dart';
import '../models/weather_forecast.dart';
import '../services/geocoding_service.dart';
import '../services/weather_service.dart';
import '../widgets/city_results_list.dart';
import '../widgets/city_search_bar.dart';
import '../widgets/error_state.dart' as error_state;
import '../widgets/forecast_list.dart';
import '../widgets/loading_state.dart' as loading_state;
import '../widgets/weather_dashboard.dart';
import '../widgets/weather_details.dart';

/// The main screen: city search, weather dashboard, details and forecast.
///
/// Owns the loading / error / content state and orchestrates the geocoding and
/// weather services.
class WeatherScreen extends StatefulWidget {
  const WeatherScreen({
    super.key,
    required this.currentThemeMode,
    required this.onCycleThemeMode,
  });

  /// The theme mode currently active in the app.
  final ThemeMode currentThemeMode;

  /// Called when the user toggles the theme from the app bar.
  final VoidCallback onCycleThemeMode;

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final GeocodingService _geocodingService = GeocodingService();
  final WeatherService _weatherService = WeatherService();
  final TextEditingController _searchController = TextEditingController();

  WeatherForecast? _weather;
  City? _selectedCity;
  List<City> _results = const [];

  bool _isLoading = false;
  bool _showResults = false;
  String? _error;
  String _lastQuery = '';

  /// City loaded automatically on first launch so the app is useful
  /// immediately. Users can still search for any other city.
  static const String _defaultCity = 'Delhi';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _loadCityByName(_defaultCity);
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _geocodingService.dispose();
    _weatherService.dispose();
    super.dispose();
  }

  IconData _themeIcon(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.system => Icons.brightness_auto_outlined,
      ThemeMode.light => Icons.light_mode_outlined,
      ThemeMode.dark => Icons.dark_mode_outlined,
    };
  }

  Future<void> _loadCityByName(String query) async {
    final name = query.trim();
    _lastQuery = name;

    if (name.isEmpty) {
      setState(() {
        _showResults = false;
        _results = const [];
        _error = 'Please enter a city name to search.';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
      _showResults = false;
    });

    try {
      final results = await _geocodingService.searchCity(name);
      if (!mounted) {
        return;
      }

      if (results.isEmpty) {
        setState(() {
          _isLoading = false;
          _error = 'No cities found for "$name". Please try a different name.';
        });
        return;
      }

      await _loadCity(results.first);
    } on ApiException catch (exception) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isLoading = false;
        _error = exception.message;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isLoading = false;
        _error = 'Failed to search. Please check your connection and try again.';
      });
    }
  }

  Future<void> _loadCity(City city) async {
    setState(() {
      _isLoading = true;
      _error = null;
      _showResults = false;
      _selectedCity = city;
    });

    try {
      final forecast = await _weatherService.fetchWeather(
        city.latitude,
        city.longitude,
        cityName: city.displayName,
        country: city.country,
      );
      if (!mounted) {
        return;
      }
      setState(() {
        _weather = forecast;
        _isLoading = false;
      });
    } on ApiException catch (exception) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isLoading = false;
        _error = exception.message;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isLoading = false;
        _error = 'Failed to load weather data. Please try again.';
      });
    }
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _showResults = false;
      _results = const [];
      _error = null;
    });
  }

  void _onRetry() {
    if (_selectedCity != null) {
      _loadCity(_selectedCity!);
    } else if (_lastQuery.isNotEmpty) {
      _loadCityByName(_lastQuery);
    } else {
      _loadCityByName(_defaultCity);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WeatherNow',
            style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: Icon(_themeIcon(widget.currentThemeMode)),
            onPressed: widget.onCycleThemeMode,
            tooltip: 'Toggle theme',
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading && _weather == null && !_showResults) {
      return const loading_state.LoadingView(message: 'Loading weather...');
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CitySearchBar(
            controller: _searchController,
            onChanged: (value) {
              if (value.isEmpty) {
                _clearSearch();
              }
            },
            onSubmitted: _loadCityByName,
            onClear: _clearSearch,
          ),
          if (_isLoading && _weather != null)
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: LinearProgressIndicator(
                minHeight: 4,
                borderRadius: BorderRadius.vertical(top: Radius.circular(4)),
              ),
            ),
          const SizedBox(height: 16),
          if (_showResults)
            CityResultsList(
              cities: _results,
              onSelect: _loadCity,
            ),
          if (!_showResults && _weather != null) _buildWeatherColumn(),
          if (!_showResults && _weather == null && _error == null)
            _buildInitialPrompt(),
          if (_error != null && _weather == null && !_showResults)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: error_state.ErrorView(
                message: _error!,
                onRetry: _onRetry,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildWeatherColumn() {
    final weather = _weather!;
    return Column(
      children: [
        WeatherDashboard(
          cityName: weather.cityName,
          country: weather.country,
          forecast: weather,
        ),
        const SizedBox(height: 16),
        WeatherDetails(forecast: weather),
        const SizedBox(height: 16),
        ForecastList(daily: weather.daily),
      ],
    );
  }

  Widget _buildInitialPrompt() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: const Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          children: [
            Icon(Icons.search_off_outlined, size: 48, color: Colors.grey),
            SizedBox(height: 12),
            Text(
              'Search for a city above to see the current weather and a '
              'five-day forecast.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
