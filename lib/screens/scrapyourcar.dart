import 'package:flutter/material.dart';

class scrapyourcar extends StatefulWidget {
  const scrapyourcar({super.key});

  @override
  State<scrapyourcar> createState() => _ScrapYourCarPageState();
}

class _ScrapYourCarPageState extends State<scrapyourcar> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController regController = TextEditingController();
  final TextEditingController ownerController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController accountController = TextEditingController();

  double estimatedValue = 0;

  void _calculateScrapValue() {
    // Simple logic: random estimate based on reg length
    estimatedValue = 25000 + (regController.text.length * 1000);
    setState(() {});
  }

  void _submitRequest() {
    if (_formKey.currentState!.validate()) {
      _calculateScrapValue();
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ScrapConfirmationPage(
            regNo: regController.text,
            owner: ownerController.text,
            amount: estimatedValue,
            account: accountController.text,
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    regController.dispose();
    ownerController.dispose();
    locationController.dispose();
    accountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scrap Your Car"),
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
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              const Text(
                "Enter Car Details for Scrapping",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 20),

              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Registration Number
                    TextFormField(
                      controller: regController,
                      decoration: InputDecoration(
                        labelText: "Car Registration Number",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        prefixIcon: const Icon(Icons.confirmation_number),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Enter registration number";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Owner Name
                    TextFormField(
                      controller: ownerController,
                      decoration: InputDecoration(
                        labelText: "Owner Name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        prefixIcon: const Icon(Icons.person),
                      ),
                      validator: (value) =>
                          value == null || value.isEmpty ? "Enter owner name" : null,
                    ),
                    const SizedBox(height: 16),

                    // Pickup Location
                    TextFormField(
                      controller: locationController,
                      decoration: InputDecoration(
                        labelText: "Pickup Location",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        prefixIcon: const Icon(Icons.location_on),
                      ),
                      validator: (value) =>
                          value == null || value.isEmpty ? "Enter pickup location" : null,
                    ),
                    const SizedBox(height: 16),

                    // Bank/UPI
                    TextFormField(
                      controller: accountController,
                      decoration: InputDecoration(
                        labelText: "Bank Account / UPI ID",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        prefixIcon: const Icon(Icons.account_balance),
                      ),
                      validator: (value) =>
                          value == null || value.isEmpty ? "Enter account/UPI" : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Upload Documents Placeholder
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListTile(
                  leading: const Icon(Icons.upload_file,
                      color: Colors.deepPurple),
                  title: const Text("Upload RC & ID Proof"),
                  subtitle: const Text("Required for scrapping approval"),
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

              // Submit Button
              Center(
                child: ElevatedButton(
                  onPressed: _submitRequest,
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
    );
  }
}

class ScrapConfirmationPage extends StatelessWidget {
  final String regNo;
  final String owner;
  final double amount;
  final String account;

  const ScrapConfirmationPage({
    super.key,
    required this.regNo,
    required this.owner,
    required this.amount,
    required this.account,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[50],
      appBar: AppBar(
        title: const Text("Request Submitted"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Card(
          elevation: 6,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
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
                  "Thank you, $owner!",
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Text(
                  "Your scrap request for vehicle $regNo has been approved.\n\n"
                  "You will receive ₹${amount.toStringAsFixed(0)} credited successfully to:\n$account",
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