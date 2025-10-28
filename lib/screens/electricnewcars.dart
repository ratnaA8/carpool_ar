import 'package:flutter/material.dart';
import 'car_detail_screen.dart';

class ElectricNewCars extends StatefulWidget {
  const ElectricNewCars({super.key});

  @override
  State<ElectricNewCars> createState() => _ElectricNewCarsState();
}

class _ElectricNewCarsState extends State<ElectricNewCars> {
  final List<Map<String, dynamic>> allCars = [
    {
      "name": "Tata Nexon EV",
      "price": "₹14.5 Lakh - ₹17.2 Lakh",
      "priceValue": 14.5,
      "torque": "245 Nm",
      "torqueValue": 245.0,
      "bodyType": "SUV",
      "safety": "5",
      "features": [
        "Long range battery",
        "Fast charging support",
        "Spacious SUV design",
      ],
      "image": "assets/images/nexon.webp",
    },
    {
      "name": "MG ZS EV",
      "price": "₹22.9 Lakh - ₹26.5 Lakh",
      "priceValue": 22.9,
      "torque": "280 Nm",
      "torqueValue": 280.0,
      "bodyType": "SUV",
      "safety": "5",
      "features": [
        "Premium interiors",
        "Large touchscreen infotainment",
        "Advanced driver assistance",
      ],
      "image": "assets/images/mg.webp",
    },
    {
      "name": "Hyundai Kona Electric",
      "price": "₹23.8 Lakh - ₹24.0 Lakh",
      "priceValue": 23.8,
      "torque": "395 Nm",
      "torqueValue": 395.0,
      "bodyType": "SUV",
      "safety": "5",
      "features": [
        "High performance EV",
        "Long driving range",
        "Compact premium SUV",
      ],
      "image": "assets/images/kona.webp",
    },
    {
      "name": "BYD Atto 3",
      "price": "₹33.9 Lakh",
      "priceValue": 33.9,
      "torque": "310 Nm",
      "torqueValue": 310.0,
      "bodyType": "SUV",
      "safety": "5",
      "features": [
        "Modern futuristic design",
        "Advanced battery tech",
        "Premium cabin experience",
      ],
      "image": "assets/images/BYD.webp",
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
      appBar: AppBar(title: const Text("Electric Cars"), backgroundColor: Colors.deepPurple),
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