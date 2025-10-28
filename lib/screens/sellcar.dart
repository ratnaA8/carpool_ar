import 'package:flutter/material.dart';

class SellYourCarPage extends StatefulWidget {
  const SellYourCarPage({super.key});

  @override
  State<SellYourCarPage> createState() => _SellYourCarPageState();
}

class _SellYourCarPageState extends State<SellYourCarPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController modelController = TextEditingController();
  final TextEditingController yearController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController mileageController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  double buyingChance = 0.0;
  double estimatedValue = 0.0;

  @override
  void dispose() {
    nameController.dispose();
    modelController.dispose();
    yearController.dispose();
    priceController.dispose();
    mileageController.dispose();
    locationController.dispose();
    super.dispose();
  }

  void _calculateBuyingChance(String priceText) {
    if (priceText.isEmpty) {
      setState(() {
        buyingChance = 0.0;
        estimatedValue = 0.0;
      });
      return;
    }

    final price = double.tryParse(priceText) ?? 0;
    // Simple estimation logic
    estimatedValue = 400000; // pretend market value
    if (price <= estimatedValue * 0.8) {
      buyingChance = 0.9;
    } else if (price <= estimatedValue) {
      buyingChance = 0.7;
    } else if (price <= estimatedValue * 1.2) {
      buyingChance = 0.5;
    } else {
      buyingChance = 0.3;
    }
    setState(() {});
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CarSoldPage(
            owner: nameController.text,
            model: modelController.text,
            year: yearController.text,
            price: priceController.text,
            location: locationController.text,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sell Your Car"),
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
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                const Text(
                  "Enter Car Details",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                const SizedBox(height: 20),

                _buildTextField(
                  controller: nameController,
                  label: "Owner Name",
                  icon: Icons.person,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter owner name" : null,
                ),
                const SizedBox(height: 16),

                _buildTextField(
                  controller: modelController,
                  label: "Car Model",
                  icon: Icons.directions_car,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter car model" : null,
                ),
                const SizedBox(height: 16),

                _buildTextField(
                  controller: yearController,
                  label: "Year of Manufacture",
                  icon: Icons.calendar_today,
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    if (v == null || v.isEmpty) return "Enter year";
                    final year = int.tryParse(v);
                    if (year == null ||
                        year < 1900 ||
                        year > DateTime.now().year) {
                      return "Enter valid year";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                _buildTextField(
                  controller: mileageController,
                  label: "Mileage (km)",
                  icon: Icons.speed,
                  keyboardType: TextInputType.number,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter mileage" : null,
                ),
                const SizedBox(height: 16),

                _buildTextField(
                  controller: locationController,
                  label: "Location",
                  icon: Icons.location_on,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter location" : null,
                ),
                const SizedBox(height: 16),

                _buildTextField(
                  controller: priceController,
                  label: "Expected Price (₹)",
                  icon: Icons.currency_rupee,
                  keyboardType: TextInputType.number,
                  onChanged: _calculateBuyingChance,
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter price" : null,
                ),
                const SizedBox(height: 20),

                if (buyingChance > 0)
                  Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Market Insights",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Estimated Market Value: ₹${estimatedValue.toStringAsFixed(0)}",
                            style: const TextStyle(
                                fontSize: 15, color: Colors.black87),
                          ),
                          const SizedBox(height: 10),
                          LinearProgressIndicator(
                            value: buyingChance,
                            backgroundColor: Colors.grey[300],
                            color: buyingChance > 0.6
                                ? Colors.green
                                : Colors.orange,
                            minHeight: 10,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "${(buyingChance * 100).toStringAsFixed(0)}% chance of selling",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: buyingChance > 0.6
                                  ? Colors.green
                                  : Colors.orange,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                const SizedBox(height: 24),

                ElevatedButton.icon(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.check_circle, color: Colors.white),
                  label: const Text(
                    "Submit Listing",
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    void Function(String)? onChanged,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        prefixIcon: Icon(icon),
      ),
      validator: validator,
    );
  }
}

class CarSoldPage extends StatelessWidget {
  final String owner;
  final String model;
  final String year;
  final String price;
  final String location;

  const CarSoldPage({
    super.key,
    required this.owner,
    required this.model,
    required this.year,
    required this.price,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[50],
      appBar: AppBar(
        title: const Text("Car Sold!"),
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
                const Icon(Icons.celebration,
                    size: 80, color: Colors.deepPurple),
                const SizedBox(height: 20),
                                Text(
                  "Congratulations $owner!",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Your $model ($year) has been successfully sold.\n\n"
                  "An amount of ₹$price has been credited successfully to your account.\n\n"
                  "Location: $location",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 14,
                    ),
                  ),
                  child: const Text(
                    "Back to Listings",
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