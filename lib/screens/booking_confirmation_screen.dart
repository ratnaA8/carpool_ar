import 'package:flutter/material.dart';
import 'home_screen.dart';

class BookingConfirmationScreen extends StatelessWidget {
  final String carModel;
  final String bookingId;
  final String amount;

  const BookingConfirmationScreen({
    super.key,
    this.carModel = "Hyundai i20",
    this.bookingId = "BK20251021",
    this.amount = "₹8,50,000",
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Booking Confirmed"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Card(
          elevation: 6,
          margin: const EdgeInsets.all(24),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.check_circle,
                    color: Colors.green, size: 100),
                const SizedBox(height: 20),
                const Text(
                  "Car booked successfully!",
                  style: TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text("Thanks for purchasing with us."),
                const SizedBox(height: 20),

                // Booking details
                Divider(color: Colors.grey.shade300, thickness: 1),
                const SizedBox(height: 10),
                _detailRow("Car Model", carModel),
                _detailRow("Booking ID", bookingId),
                _detailRow("Amount Paid", amount),
                const SizedBox(height: 20),

                // Only Go Home button
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const HomeScreen()),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "Go Home",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w500)),
          Text(value,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}