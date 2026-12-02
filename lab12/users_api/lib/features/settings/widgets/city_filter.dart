import 'package:flutter/material.dart';

class CityFilter extends StatelessWidget {
  const CityFilter({
    super.key,
    required this.cities,
    required this.selectedCity,
    required this.onChanged,
  });

  final List<String> cities;
  final String? selectedCity;
  final Future<void> Function(String?) onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: selectedCity ?? '',
      decoration: const InputDecoration(
        labelText: 'City filter',
        border: OutlineInputBorder(),
      ),
      items: [
        const DropdownMenuItem<String>(value: '', child: Text('All cities')),
        for (final city in cities)
          DropdownMenuItem<String>(value: city, child: Text(city)),
      ],
      onChanged: (value) async {
        await onChanged(value == '' ? null : value);
      },
    );
  }
}
