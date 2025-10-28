import 'package:flutter/material.dart';
import '../models/car.dart';

class BookingFormScreen extends StatefulWidget {
  const BookingFormScreen({super.key});

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  final pickupController = TextEditingController();
  final dropController = TextEditingController();
  DateTime? pickupTime;

  @override
  Widget build(BuildContext context) {
    final car = ModalRoute.of(context)!.settings.arguments as Car?;
    final canProceed = pickupController.text.isNotEmpty && dropController.text.isNotEmpty && pickupTime != null;

    return Scaffold(
      appBar: AppBar(title: const Text('Booking Form')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(car?.title ?? 'Car', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            TextField(controller: pickupController, decoration: const InputDecoration(labelText: 'Pickup location', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            TextField(controller: dropController, decoration: const InputDecoration(labelText: 'Drop location', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: OutlinedButton(
                  onPressed: () async {
                    final now = DateTime.now();
                    final picked = await showDatePicker(context: context, initialDate: now, firstDate: now, lastDate: now.add(const Duration(days: 30)));
                    if (picked != null) {
                      setState(() => pickupTime = DateTime(picked.year, picked.month, picked.day, 10));
                    }
                  },
                  child: Text(pickupTime == null ? 'Select date' : pickupTime!.toIso8601String()),
                )),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: canProceed ? () {
                  Navigator.pushNamed(context, '/payment', arguments: {
                    'car': car,
                    'pickup': pickupController.text,
                    'drop': dropController.text,
                    'pickupTime': pickupTime!.toIso8601String(),
                  });
                } : null,
                child: const Text('Proceed to Payment'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}