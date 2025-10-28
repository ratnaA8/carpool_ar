import 'package:flutter/material.dart';

class CheckCarValuationPage extends StatefulWidget {
  const CheckCarValuationPage({super.key});

  @override
  State<CheckCarValuationPage> createState() => _CheckCarValuationPageState();
}

class _CheckCarValuationPageState extends State<CheckCarValuationPage> {
  final TextEditingController modelController = TextEditingController();
  final TextEditingController yearController = TextEditingController();
  final TextEditingController kmsController = TextEditingController();

  String? valuationResult;
  String fuelType = "Petrol";
  String transmission = "Manual";

  @override
  void dispose() {
    modelController.dispose();
    yearController.dispose();
    kmsController.dispose();
    super.dispose();
  }

  void calculateValuation() {
    if (modelController.text.isEmpty ||
        yearController.text.isEmpty ||
        kmsController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    final int year = int.tryParse(yearController.text) ?? DateTime.now().year;
    final int kms = int.tryParse(kmsController.text) ?? 0;
    final int carAge = DateTime.now().year - year;

    // 👉 Simple depreciation logic
    double basePrice = 1000000; // Assume 10L base
    basePrice -= carAge * 50000; // Depreciation per year
    basePrice -= (kms / 1000) * 200; // Depreciation per 1000 km

    // Adjustments
    if (fuelType == "Diesel") basePrice += 20000;
    if (transmission == "Automatic") basePrice += 30000;

    // Clamp value
    basePrice = basePrice.clamp(50000, 1000000);

    setState(() {
      valuationResult =
          "Estimated Price for ${modelController.text} ($year)\nFuel: $fuelType | Transmission: $transmission\n\n₹${basePrice.toStringAsFixed(0)}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Check Car Valuation"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Color(0xFFEDE7F6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              const Text(
                "Enter Car Details",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 20),

              // Car Model
              TextField(
                controller: modelController,
                decoration: InputDecoration(
                  labelText: "Car Model",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefixIcon: const Icon(Icons.directions_car),
                ),
              ),
              const SizedBox(height: 16),

              // Year of Manufacture
              TextField(
                controller: yearController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Year of Manufacture",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefixIcon: const Icon(Icons.calendar_today),
                ),
              ),
              const SizedBox(height: 16),

              // Kilometers Driven
              TextField(
                controller: kmsController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Kilometers Driven",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefixIcon: const Icon(Icons.speed),
                ),
              ),
              const SizedBox(height: 16),

              // Fuel Type
              DropdownButtonFormField<String>(
                initialValue: fuelType,
                items: ["Petrol", "Diesel", "Electric", "Hybrid"]
                    .map((f) => DropdownMenuItem(
                          value: f,
                          child: Text(f),
                        ))
                    .toList(),
                onChanged: (val) => setState(() => fuelType = val!),
                decoration: InputDecoration(
                  labelText: "Fuel Type",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Transmission
              DropdownButtonFormField<String>(
                initialValue: transmission,
                items: ["Manual", "Automatic"]
                    .map((t) => DropdownMenuItem(
                          value: t,
                          child: Text(t),
                        ))
                    .toList(),
                onChanged: (val) => setState(() => transmission = val!),
                decoration: InputDecoration(
                  labelText: "Transmission",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Button
              ElevatedButton(
                onPressed: calculateValuation,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Check Valuation",
                  style: TextStyle(color: Colors.white),
                ),
              ),

              const SizedBox(height: 30),

              // Result
              if (valuationResult != null)
                Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(top: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      valuationResult!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}