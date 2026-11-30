import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

/// The city search field shown at the top of the screen.
///
/// Displays a leading search icon and a clear button whenever the text is not
/// empty.
class CitySearchBar extends StatelessWidget {
  const CitySearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onSubmitted,
    required this.onClear,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final hasText = controller.text.isNotEmpty;

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: TextField(
        controller: controller,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        textInputAction: TextInputAction.search,
        textCapitalization: TextCapitalization.words,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        decoration: InputDecoration(
          isDense: true,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          prefixIcon: const Icon(Icons.search, color: AppColors.primary, size: 22),
          suffixIcon: hasText
              ? IconButton(
                  icon: const Icon(Icons.close, size: 20),
                  onPressed: onClear,
                  visualDensity: VisualDensity.compact,
                  tooltip: 'Clear',
                )
              : null,
          hintText: 'Search a city...',
          border: InputBorder.none,
        ),
      ),
    );
  }
}
