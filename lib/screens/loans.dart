import 'package:flutter/material.dart';
import 'dart:math';

class loans extends StatelessWidget {
  const loans({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Loans"),
        backgroundColor: Colors.deepPurple,
        elevation: 4,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Color(0xFFEDE7F6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            Text(
              "Loan Options",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            SizedBox(height: 20),

            LoanCard(
              title: "Car Loan",
              description: "Get easy financing for your new or used car.",
              icon: Icons.directions_car,
            ),
            LoanCard(
              title: "Personal Loan",
              description: "Flexible personal loans with quick approval.",
              icon: Icons.person,
            ),
            LoanCard(
              title: "Loan Against Car",
              description: "Use your car as collateral to get funds instantly.",
              icon: Icons.account_balance_wallet,
            ),

            SizedBox(height: 30),
            Text(
              "Quick EMI Calculator",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            SizedBox(height: 10),
            LoanCalculator(),
          ],
        ),
      ),
    );
  }
}

class LoanCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const LoanCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
  });

  void _showLoanDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text("Apply for $title"),
        content: Text(
          "You are applying for a $title.\n\n$description\n\n"
          "Eligibility:\n• Age: 21–60 years\n• Stable income\n• Good credit score",
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Application submitted for $title!")),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              "Confirm",
              style: TextStyle(color: Colors.white), // ✅ White text
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: Colors.deepPurple.withOpacity(0.1),
              child: Icon(icon, color: Colors.deepPurple, size: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () => _showLoanDialog(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                "Apply",
                style: TextStyle(color: Colors.white), // ✅ White text
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LoanCalculator extends StatefulWidget {
  const LoanCalculator({super.key});

  @override
  State<LoanCalculator> createState() => _LoanCalculatorState();
}

class _LoanCalculatorState extends State<LoanCalculator> {
  double loanAmount = 500000;
  double interestRate = 10;
  int tenure = 5;
  double emi = 0;

  void _calculateEMI() {
    final monthlyRate = interestRate / 12 / 100;
    final months = tenure * 12;
    emi = (loanAmount * monthlyRate * pow(1 + monthlyRate, months)) /
        (pow(1 + monthlyRate, months) - 1);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Slider(
              value: loanAmount,
              min: 50000,
              max: 2000000,
              divisions: 40,
              label: "₹${loanAmount.toStringAsFixed(0)}",
              activeColor: Colors.deepPurple,
              onChanged: (v) => setState(() => loanAmount = v),
            ),
            Text("Loan Amount: ₹${loanAmount.toStringAsFixed(0)}"),

            Slider(
              value: interestRate,
              min: 5,
              max: 20,
              divisions: 15,
              label: "${interestRate.toStringAsFixed(1)}%",
              activeColor: Colors.deepPurple,
              onChanged: (v) => setState(() => interestRate = v),
            ),
            Text("Interest Rate: ${interestRate.toStringAsFixed(1)}%"),

            Slider(
              value: tenure.toDouble(),
              min: 1,
              max: 15,
              divisions: 14,
              label: "$tenure years",
              activeColor: Colors.deepPurple,
              onChanged: (v) => setState(() => tenure = v.toInt()),
            ),
            Text("Tenure: $tenure years"),

            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _calculateEMI,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              ),
              child: const Text(
                "Calculate EMI",
                style: TextStyle(color: Colors.white), // ✅ White text
              ),
            ),
            const SizedBox(height: 12),
            if (emi > 0)
              Text(
                "Estimated EMI: ₹${emi.toStringAsFixed(0)} / month",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
          ],
        ),
      ),
    );
  }
}