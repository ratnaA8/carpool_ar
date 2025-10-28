import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cars_provider.dart';

class FiltersScreen extends StatefulWidget {
  const FiltersScreen({super.key});

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  String selectedCity = 'All';
  String selectedFuel = 'All';
  String selectedTx = 'All';

  @override
  Widget build(BuildContext context) {
    const cities = ['All','Hyderabad','Bengaluru','Mumbai','Delhi','Chennai','Pune','Kolkata'];
    const fuels = ['All','Petrol','Diesel','CNG','Electric'];
    const txs = ['All','Manual','Automatic'];

    return Scaffold(
      appBar: AppBar(title: const Text('Filters')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            FilterDropdown(
              label: 'City',
              items: cities,
              value: selectedCity,
              onChanged: (v) => setState(() => selectedCity = v),
            ),
            const SizedBox(height: 12),
            FilterDropdown(
              label: 'Fuel',
              items: fuels,
              value: selectedFuel,
              onChanged: (v) => setState(() => selectedFuel = v),
            ),
            const SizedBox(height: 12),
            FilterDropdown(
              label: 'Transmission',
              items: txs,
              value: selectedTx,
              onChanged: (v) => setState(() => selectedTx = v),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final provider = context.read<CarsProvider>();
                  provider.setCity(selectedCity);
                  provider.setFuel(selectedFuel);
                  provider.setTransmission(selectedTx);
                  Navigator.pop(context);
                },
                child: const Text('Apply Filters'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FilterDropdown extends StatelessWidget {
  final String label;
  final List<String> items;
  final String value;
  final void Function(String) onChanged;

  const FilterDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: (v) => onChanged(v!),
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
    );
  }
}