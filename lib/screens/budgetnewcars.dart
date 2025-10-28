import 'package:flutter/material.dart';
import 'car_detail_screen.dart';

class BudgetNewCars extends StatefulWidget {
  const BudgetNewCars({super.key});

  @override
  State<BudgetNewCars> createState() => _BudgetNewCarsState();
}

class _BudgetNewCarsState extends State<BudgetNewCars> {
  final List<Map<String, dynamic>> allCars = [
    {
      "name": "Maruti Suzuki Alto K10",
      "price": "₹4.26L - ₹6.31L",
      "priceValue": 4.26,
      "torque": "111.70 Nm",
      "torqueValue": 111.7,
      "bodyType": "Sedan",
      "safety": "3",
      "features": [
        "Feature-rich compact sedan",
        "Spacious interior",
        "Improved fuel efficiency",
      ],
      "image": "assets/images/altok10.webp",
    },
    {
      "name": "Maruti Suzuki Swift",
      "price": "₹5.79L - ₹8.80L",
      "priceValue": 5.79,
      "torque": "111.70 Nm",
      "torqueValue": 111.7,
      "bodyType": "Hatchback",
      "safety": "5",
      "features": [
        "Fun & fuel-efficient hatch",
        "Modern design",
        "Feature-rich options",
      ],
      "image": "assets/images/swift.webp",
    },
    {
      "name": "Maruti Suzuki Fronx",
      "price": "₹5.54L - ₹7.42L",
      "priceValue": 5.54,
      "torque": "113 Nm",
      "torqueValue": 113.0,
      "bodyType": "Hatchback",
      "safety": "1",
      "features": [
        "Affordable & practical hatchback",
        "City-friendly commuter",
        "Fuel-efficient choice",
      ],
      "image": "assets/images/fronx.webp",
    },
    {
      "name": "Tata Nexon",
      "price": "₹6.85L - ₹12.88L",
      "priceValue": 6.85,
      "torque": "147 Nm",
      "torqueValue": 147.0,
      "bodyType": "SUV",
      "safety": "4",
      "features": [
        "Stylish compact SUV",
        "Premium interiors",
        "Advanced safety features",
      ],
      "image": "assets/images/nexon.webp",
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
      appBar: AppBar(title: const Text("Budget Cars"), backgroundColor: Colors.deepPurple),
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