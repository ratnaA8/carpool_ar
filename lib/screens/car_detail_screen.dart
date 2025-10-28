import 'package:flutter/material.dart';
import 'ARCameraPage.dart';
import 'booking_confirmation_screen.dart'; // make sure you have HomeScreen defined

class car_detail_screen extends StatelessWidget {
  final Map<String, dynamic> car;

  const car_detail_screen({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(car["name"]),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // Car Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                car["image"],
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),

            // Car Name + Price
            Text(
              car["name"],
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              car["price"],
              style: const TextStyle(
                  fontSize: 18, color: Colors.deepPurple, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),

            // Specs
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _SpecItem(icon: Icons.speed, label: "${car["torque"]} Torque"),
                _SpecItem(icon: Icons.directions_car, label: car["bodyType"]),
                _SpecItem(icon: Icons.star, label: "Safety ${car["safety"]}"),
              ],
            ),
            const SizedBox(height: 16),

            // Features
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: (car["features"] as List<String>)
                  .map((f) => Row(
                        children: [
                          const Icon(Icons.check_circle, color: Colors.green, size: 18),
                          const SizedBox(width: 6),
                          Expanded(child: Text(f)),
                        ],
                      ))
                  .toList(),
            ),
            const SizedBox(height: 24),

            // Buttons
            ElevatedButton(
              onPressed: () async {
                // Navigate to AR Camera Page
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ARCameraPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlue,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text("View in AR"),
            ),
            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: () {
                // Navigate to Booking Confirmation
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const BookingConfirmationScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text("Buy"),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpecItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _SpecItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.deepPurple),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}