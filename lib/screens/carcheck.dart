import 'package:flutter/material.dart';

class carcheck extends StatefulWidget {
  const carcheck({super.key});

  @override
  State<carcheck> createState() => _CarCheckPageState();
}

class _CarCheckPageState extends State<carcheck> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController regController = TextEditingController();

  Map<String, String>? carDetails;

  void _checkCar() {
    if (_formKey.currentState!.validate()) {
      // Simulated car details (in real app, fetch from API)
      setState(() {
        carDetails = {
          "Registration": regController.text,
          "Owner": "Ravi Kumar",
          "Model": "Hyundai i20",
          "Year": "2019",
          "Insurance": "Valid till Dec 2025",
          "Status": "No pending challans",
        };
      });
    }
  }

  @override
  void dispose() {
    regController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Car Check"),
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Check Car Details",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 20),

              // Registration number input
              Form(
                key: _formKey,
                child: TextFormField(
                  controller: regController,
                  decoration: InputDecoration(
                    labelText: "Enter Car Registration Number",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.confirmation_number),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter a registration number";
                    }
                    if (value.length < 6) {
                      return "Enter a valid registration number";
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 20),

              // Check button
              Center(
                child: ElevatedButton(
                  onPressed: _checkCar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "Check Now",
                    style: TextStyle(fontSize: 16, color: Colors.white), // ✅ White text
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Results
              Expanded(
                child: carDetails == null
                    ? Center(
                        child: Text(
                          "Car details will appear here",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      )
                    : Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: ListView(
                            children: carDetails!.entries.map((entry) {
                              return ListTile(
                                leading: const Icon(Icons.check_circle,
                                    color: Colors.deepPurple),
                                title: Text(
                                  entry.key,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                                subtitle: Text(entry.value),
                              );
                            }).toList(),
                          ),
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