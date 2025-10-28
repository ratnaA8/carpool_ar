import 'package:flutter/material.dart';
import '../models/car.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String method = 'UPI';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>? ?? {};
    final car = args['car'] as Car?;
    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(car?.title ?? 'Car', style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            const Text('Select Payment Method'),
            const SizedBox(height: 8),
            DropdownButton<String>(
              value: method,
              items: const ['UPI', 'Card', 'Cash'].map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
              onChanged: (v) => setState(() => method = v ?? 'UPI'),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/confirmation', arguments: {
                    'car': car,
                    'paymentMethod': method,
                    'transactionId': 'TXN${DateTime.now().millisecondsSinceEpoch}',
                  });
                },
                child: const Text('Pay'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}