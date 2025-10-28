import 'package:flutter/material.dart';
import 'car_detail_screen.dart';

class PremiumNewCars extends StatefulWidget {
  const PremiumNewCars({super.key});

  @override
  State<PremiumNewCars> createState() => _PremiumNewCarsState();
}

class _PremiumNewCarsState extends State<PremiumNewCars> {
  final List<Map<String, dynamic>> allCars = [
    {
      "name": "Mercedes-Benz C-Class",
      "price": "₹55.0 Lakh",
      "priceValue": 55.0,
      "torque": "280 Nm",
      "torqueValue": 280.0,
      "bodyType": "Sedan",
      "safety": "5",
      "features": [
        "Luxury interior",
        "Advanced safety features",
        "Smooth automatic transmission",
      ],
      "image": "assets/images/mercedesbenzc.webp",
    },
    {
      "name": "BMW 3 Series",
      "price": "₹52.0 Lakh",
      "priceValue": 52.0,
      "torque": "400 Nm",
      "torqueValue": 400.0,
      "bodyType": "Sedan",
      "safety": "5",
      "features": [
        "Sporty handling",
        "Premium design",
        "Feature-rich infotainment",
      ],
      "image": "assets/images/bmw3series.webp",
    },
    {
      "name": "Audi A6",
      "price": "₹65.0 Lakh",
      "priceValue": 65.0,
      "torque": "370 Nm",
      "torqueValue": 370.0,
      "bodyType": "Sedan",
      "safety": "5",
      "features": [
        "Spacious luxury sedan",
        "Virtual cockpit",
        "High-end comfort",
      ],
      "image": "assets/images/audia6.webp",
    },
    {
      "name": "Jaguar XF",
      "price": "₹71.0 Lakh",
      "priceValue": 71.0,
      "torque": "430 Nm",
      "torqueValue": 430.0,
      "bodyType": "Sedan",
      "safety": "5",
      "features": [
        "Elegant British design",
        "Powerful engine",
        "Premium interiors",
      ],
      "image": "assets/images/jaguar.webp",
    },
  ];

  String selectedBodyType = "All";
  String selectedSafety = "All";
  String selectedSort = "None";
  final Set<int> selectedIndexes = {};

  List<Map<String, dynamic>> get filteredAndSortedCars {
    List<Map<String, dynamic>> filtered = allCars.where((car) {
      final matchesBody = selectedBodyType == "All" || car["bodyType"] == selectedBodyType;
      final matchesSafety = selectedSafety == "All" || int.parse(car["safety"]) >= int.parse(selectedSafety);
      return matchesBody && matchesSafety;
    }).toList();

    switch (selectedSort) {
      case "Price ↑":
        filtered.sort((a, b) => a["priceValue"].compareTo(b["priceValue"]));
        break;
      case "Price ↓":
        filtered.sort((a, b) => b["priceValue"].compareTo(a["priceValue"]));
        break;
      case "Safety":
        filtered.sort((a, b) => int.parse(b["safety"]).compareTo(int.parse(a["safety"])));
        break;
      case "Torque":
        filtered.sort((a, b) => b["torqueValue"].compareTo(a["torqueValue"]));
        break;
    }

    return filtered;
  }

  void toggleCompare(int index) {
    setState(() {
      if (selectedIndexes.contains(index)) {
        selectedIndexes.remove(index);
      } else {
        selectedIndexes.add(index);
      }
    });
  }

  void openComparePage() {
    final selectedCars = selectedIndexes.map((i) => filteredAndSortedCars[i]).toList();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CompareCarsPage(cars: selectedCars),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cars = filteredAndSortedCars;

    return Scaffold(
      appBar: AppBar(title: const Text("Premium Cars"), backgroundColor: Colors.deepPurple),
      body: Column(
        children: [
          // Filter + Sort Row
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: selectedBodyType,
                    decoration: const InputDecoration(labelText: "Body Type"),
                    items: ["All", "Hatchback", "Sedan", "SUV"]
                        .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                        .toList(),
                    onChanged: (val) => setState(() => selectedBodyType = val!),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: selectedSafety,
                    decoration: const InputDecoration(labelText: "Min Safety"),
                    items: ["All", "1", "2", "3", "4", "5"]
                        .map((rating) => DropdownMenuItem(value: rating, child: Text(rating)))
                        .toList(),
                    onChanged: (val) => setState(() => selectedSafety = val!),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: selectedSort,
                    decoration: const InputDecoration(labelText: "Sort By"),
                    items: ["None", "Price ↑", "Price ↓", "Safety", "Torque"]
                        .map((sort) => DropdownMenuItem(value: sort, child: Text(sort)))
                        .toList(),
                    onChanged: (val) => setState(() => selectedSort = val!),
                  ),
                ),
              ],
            ),
          ),

          // Car List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cars.length,
              itemBuilder: (context, index) {
                final car = cars[index];
                final isSelected = selectedIndexes.contains(index);
                return Card(
                  margin: const EdgeInsets.only(bottom: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(car["image"], height: 180, fit: BoxFit.cover),
                        const SizedBox(height: 12),
                        Text(car["name"],
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        Text(car["price"],
                            style: const TextStyle(
                                fontSize: 16, color: Colors.deepPurple, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        Text("Torque: ${car["torque"]}"),
                        Text("Body Type: ${car["bodyType"]}"),
                        Text("Safety Rating: ⭐ ${car["safety"]}/5"),
                        const SizedBox(height: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: (car["features"] as List<String>)
                              .map((f) => Text("• $f"))
                              .toList(),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            OutlinedButton(
                              onPressed: () => toggleCompare(index),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                    color: isSelected ? Colors.deepPurple : Colors.grey),
                              ),
                              child: Text(isSelected ? "Remove" : "Compare"),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => car_detail_screen(car: car),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepPurple,
                              ),
                              child: const Text(
                                "Grab Hot Deals",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: selectedIndexes.length >= 2
          ? FloatingActionButton.extended(
              backgroundColor: Colors.deepPurple,
              icon: const Icon(Icons.compare),
              label: const Text("Compare Now"),
              onPressed: openComparePage,
            )
          : null,
    );
  }
}

class CompareCarsPage extends StatelessWidget {
  final List<Map<String, dynamic>> cars;

  const CompareCarsPage({super.key, required this.cars});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Compare Cars"),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        scrollDirection: Axis.horizontal,
        child: Row(
          children: cars.map((car) {
            return Container(
              width: 250,
              margin: const EdgeInsets.only(right: 16),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.asset(car["image"], height: 120, fit: BoxFit.cover),
                      const SizedBox(height: 8),
                      Text(
                        car["name"],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        car["price"],
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.deepPurple,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text("Torque: ${car["torque"]}"),
                      Text("Body Type: ${car["bodyType"]}"),
                      Text("Safety: ⭐ ${car["safety"]}/5"),
                      const SizedBox(height: 6),
                      const Text(
                        "Features:",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      ...((car["features"] as List<String>)
                          .map((f) => Text("• $f"))
                          .toList()),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}