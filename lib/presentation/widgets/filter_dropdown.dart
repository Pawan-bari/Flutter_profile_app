import 'package:flutter/material.dart';

class FilterDropdown extends StatelessWidget {
  final List<String> countries;
  final String? selectedCountry;
  final ValueChanged<String?> onChanged;

  const FilterDropdown({
    super.key,
    required this.countries,
    required this.selectedCountry,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (countries.isEmpty) {
      return const SizedBox.shrink();
    }

    return PopupMenuButton<String>(
      icon: Badge(
        isLabelVisible: selectedCountry != null,
        backgroundColor: Colors.red,
        child: const Icon(Icons.filter_list, color: Color.fromARGB(255, 0, 0, 0)),
      ),
      tooltip: 'Filter by country',
      color: const Color(0xFF2A2A2A),
      onSelected: (value) {
        if (value == 'all') {
          onChanged(null);
        } else {
          onChanged(value);
        }
      },
      itemBuilder: (context) {
        return [
          const PopupMenuItem(
            value: 'all',
            child: Row(
              children: [
                Icon(Icons.clear_all, size: 20, color: Colors.white),
                SizedBox(width: 12),
                Text('All Countries', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          const PopupMenuDivider(),
          ...countries.map((country) {
            return PopupMenuItem(
              value: country,
              child: Row(
                children: [
                  Icon(
                    Icons.location_on,
                    size: 20,
                    color: selectedCountry == country
                        ? Colors.blue
                        : Colors.white,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      country,
                      style: TextStyle(
                        color: selectedCountry == country
                            ? Colors.blue
                            : Colors.white,
                        fontWeight: selectedCountry == country
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                  if (selectedCountry == country)
                    const Icon(Icons.check, size: 20, color: Colors.blue),
                ],
              ),
            );
          }).toList(),
        ];
      },
    );
  }
}
