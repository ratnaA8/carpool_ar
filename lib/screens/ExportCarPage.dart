import 'package:flutter/material.dart';

class ExportCarPage extends StatefulWidget {
  const ExportCarPage({super.key});

  @override
  State<ExportCarPage> createState() => _ExportCarPageState();
}

class _ExportCarPageState extends State<ExportCarPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController modelController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController regController = TextEditingController();
  final TextEditingController buyerController = TextEditingController();
  final TextEditingController portController = TextEditingController();

  @override
  void dispose() {
    modelController.dispose();
    countryController.dispose();
    regController.dispose();
    buyerController.dispose();
    portController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ExportConfirmationPage(
            model: modelController.text,
            country: countryController.text,
            regNo: regController.text,
            buyer: buyerController.text,
            port: portController.text,
          ),
        ),
      );
    }
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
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
        title: const Text("Export Car"),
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
                  "Enter Car Export Details",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                const SizedBox(height: 20),

                _buildTextField(
                  controller: modelController,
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
                  controller: countryController,
                  label: "Destination Country",
                  icon: Icons.public,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter destination country" : null,
                ),
                const SizedBox(height: 16),

                _buildTextField(
                  controller: buyerController,
                  label: "Buyer / Importer Name",
                  icon: Icons.person,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter buyer name" : null,
                ),
                const SizedBox(height: 16),

                _buildTextField(
                  controller: portController,
                  label: "Port of Shipment",
                  icon: Icons.local_shipping,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter port of shipment" : null,
                ),
                const SizedBox(height: 16),

                // Upload Documents Placeholder
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListTile(
                    leading: const Icon(Icons.upload_file,
                        color: Colors.deepPurple),
                    title: const Text("Upload Export Documents"),
                    trailing: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text("Upload feature coming soon")),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                      ),
                      child: const Text(
                        "Upload",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                Center(
                  child: ElevatedButton(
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
                      "Submit Request",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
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

class ExportConfirmationPage extends StatelessWidget {
  final String model;
  final String country;
  final String regNo;
  final String buyer;
  final String port;

  const ExportConfirmationPage({
    super.key,
    required this.model,
    required this.country,
    required this.regNo,
    required this.buyer,
    required this.port,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[50],
      appBar: AppBar(
        title: const Text("Export Submitted"),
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
                const Text(
                  "Export Request Confirmed!",
                  style: TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Text(
                  "Car: $model\nReg No: $regNo\nDestination: $country\nBuyer: $buyer\nPort: $port\n\n"
                  "Your export request has been submitted successfully.",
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