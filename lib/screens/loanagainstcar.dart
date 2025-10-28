import 'dart:math';
import 'package:flutter/material.dart';

class LoanAgainstCarPage extends StatefulWidget {
  const LoanAgainstCarPage({super.key});

  @override
  State<LoanAgainstCarPage> createState() => _LoanAgainstCarPageState();
}

class _LoanAgainstCarPageState extends State<LoanAgainstCarPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController carModelController = TextEditingController();
  final TextEditingController regController = TextEditingController();
  final TextEditingController loanAmountController = TextEditingController();
  final TextEditingController tenureController = TextEditingController();
  final TextEditingController rateController = TextEditingController();

  double emi = 0;

  @override
  void dispose() {
    nameController.dispose();
    carModelController.dispose();
    regController.dispose();
    loanAmountController.dispose();
    tenureController.dispose();
    rateController.dispose();
    super.dispose();
  }

  void _calculateEMI() {
    final amount = double.tryParse(loanAmountController.text) ?? 0;
    final rate = double.tryParse(rateController.text) ?? 0;
    final tenure = int.tryParse(tenureController.text) ?? 0;

    if (amount > 0 && rate > 0 && tenure > 0) {
      final monthlyRate = rate / 12 / 100;
      final months = tenure * 12;
      emi = (amount * monthlyRate * pow(1 + monthlyRate, months)) /
          (pow(1 + monthlyRate, months) - 1);
      setState(() {});
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _calculateEMI();
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => LoanAgainstCarConfirmationPage(
            name: nameController.text,
            carModel: carModelController.text,
            regNo: regController.text,
            amount: loanAmountController.text,
            emi: emi,
          ),
        ),
      );
    }
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        prefixIcon: Icon(icon),
      ),
      validator: validator,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Loan Against Car"),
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
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                const Text(
                  "Apply for Loan Against Car",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                const SizedBox(height: 20),

                _buildTextField(
                  controller: nameController,
                  label: "Full Name",
                  icon: Icons.person,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter your name" : null,
                ),
                const SizedBox(height: 16),

                _buildTextField(
                  controller: carModelController,
                  label: "Car Model",
                  icon: Icons.directions_car,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter car model" : null,
                ),
                const SizedBox(height: 16),

                _buildTextField(
                  controller: regController,
                  label: "Car Registration Number",
                  icon: Icons.confirmation_number,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter registration number" : null,
                ),
                const SizedBox(height: 16),

                _buildTextField(
                  controller: loanAmountController,
                  label: "Loan Amount Required (₹)",
                  icon: Icons.account_balance,
                  keyboardType: TextInputType.number,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter loan amount" : null,
                ),
                const SizedBox(height: 16),

                _buildTextField(
                  controller: tenureController,
                  label: "Tenure (Years)",
                  icon: Icons.calendar_month,
                  keyboardType: TextInputType.number,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter tenure" : null,
                ),
                const SizedBox(height: 16),

                _buildTextField(
                  controller: rateController,
                  label: "Interest Rate (%)",
                  icon: Icons.percent,
                  keyboardType: TextInputType.number,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter rate" : null,
                ),
                const SizedBox(height: 24),

                if (emi > 0)
                  Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        "Estimated EMI: ₹${emi.toStringAsFixed(0)} / month",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ),
                  ),

                const SizedBox(height: 24),

                ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "Submit Application",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LoanAgainstCarConfirmationPage extends StatelessWidget {
  final String name;
  final String carModel;
  final String regNo;
  final String amount;
  final double emi;

  const LoanAgainstCarConfirmationPage({
    super.key,
    required this.name,
    required this.carModel,
    required this.regNo,
    required this.amount,
    required this.emi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[50],
      appBar: AppBar(
        title: const Text("Application Submitted"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
          margin: const EdgeInsets.all(24),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.check_circle,
                    size: 80, color: Colors.deepPurple),
                const SizedBox(height: 20),
                Text(
                  "Thank you, $name!",
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Text(
                  "Your loan request against $carModel\n(Reg: $regNo) "
                  "for ₹$amount has been submitted successfully.\n\n"
                  "Estimated EMI: ₹${emi.toStringAsFixed(0)} / month",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 14),
                  ),
                  child: const Text(
                    "Back",
                    style: TextStyle(color: Colors.white),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}