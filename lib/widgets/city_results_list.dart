import 'package:flutter/material.dart';

import '../models/city.dart';

/// A list of geocoding results that the user can tap to select a city.
class CityResultsList extends StatelessWidget {
  const CityResultsList({
    super.key,
    required this.cities,
    required this.onSelect,
  });

  final List<City> cities;
  final ValueChanged<City> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final city in cities)
            ListTile(
              onTap: () => onSelect(city),
              leading: CircleAvatar(
                radius: 20,
                child: Icon(
                  Icons.place_outlined,
                  size: 20,
                  color: theme.colorScheme.primary,
                ),
              ),
              title: Text(
                city.displayName,
                style: theme.textTheme.titleMedium,
              ),
              subtitle: Text(
                city.country.isNotEmpty ? city.country : 'Unknown location',
                style: theme.textTheme.bodySmall,
              ),
              trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              isThreeLine: false,
            ),
        ],
      ),
    );
  }
}
