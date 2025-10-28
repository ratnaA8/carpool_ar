import 'package:flutter/material.dart';
import 'car_detail_screen.dart';

// Import all screens
import 'all.dart';
import 'buycar.dart';
import 'sellcar.dart';
import 'loans.dart';
import 'carcheck.dart';
import 'allnewcars.dart';
import 'budgetnewcars.dart';
import 'premiumnewcars.dart';
import 'electricnewcars.dart';
import 'checkcarvaluation.dart';
import 'scrapyourcar.dart';
import 'ExportCarPage.dart';
import 'newcarloan.dart';
import 'personalloan.dart';
import 'loanagainstcar.dart';
import 'mycars.dart';
import 'account.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCity = "Hyderabad";
  final List<String> cities = [
    "Hyderabad",
    "Bengaluru",
    "Chennai",
    "Delhi",
    "Mumbai",
    "Pune",
    "Kolkata"
  ];

  final TextEditingController _searchController = TextEditingController();
  String searchQuery = "";
  // ✅ Add these inside _HomeScreenState
String userName = "Ganesh";
String userEmail = "ganesh@example.com";

  final List<Map<String, dynamic>> allCars = [
    // All/Budget
    {
      "name": "Maruti Suzuki Victoris",
      "price": "₹6.26L - ₹9.31L",
      "torque": "111.70 Nm",
      "bodyType": "Sedan",
      "safety": "5",
      "features": [
        "Feature-rich compact sedan",
        "Spacious interior",
        "Improved fuel efficiency",
      ],
      "image": "assets/images/victoris1.webp",
    },
    {
      "name": "Maruti Suzuki Swift",
      "price": "₹5.79L - ₹8.80L",
      "torque": "111.70 Nm",
      "bodyType": "Hatchback",
      "safety": "5",
      "features": [
        "Fun & fuel-efficient hatch",
        "Modern design",
        "Feature-rich options",
      ],
      "image": "assets/images/swift.webp",
    },
    {
      "name": "Maruti Suzuki Fronx",
      "price": "₹5.54L - ₹7.42L",
      "torque": "113 Nm",
      "bodyType": "Hatchback",
      "safety": "1",
      "features": [
        "Affordable & practical hatchback",
        "City-friendly commuter",
        "Fuel-efficient choice",
      ],
      "image": "assets/images/fronx.webp",
    },
    {
      "name": "Tata Nexon",
      "price": "₹6.85L - ₹12.88L",
      "torque": "147 Nm",
      "bodyType": "SUV",
      "safety": "4",
      "features": [
        "Stylish compact SUV",
        "Premium interiors",
        "Advanced safety features",
      ],
      "image": "assets/images/nexon.webp",
    },

    // Premium
    {
      "name": "Mercedes-Benz C-Class",
      "price": "₹55.0 Lakh",
      "torque": "280 Nm",
      "bodyType": "Sedan",
      "safety": "5",
      "features": [
        "Luxury interior",
        "Advanced safety features",
        "Smooth automatic transmission",
      ],
      "image": "assets/images/mercedesbenzc.webp",
    },
    {
      "name": "BMW 3 Series",
      "price": "₹52.0 Lakh",
      "torque": "400 Nm",
      "bodyType": "Sedan",
      "safety": "5",
      "features": [
        "Sporty handling",
        "Premium design",
        "Feature-rich infotainment",
      ],
      "image": "assets/images/bmw3series.webp",
    },
    {
      "name": "Audi A6",
      "price": "₹65.0 Lakh",
      "torque": "370 Nm",
      "bodyType": "Sedan",
      "safety": "5",
      "features": [
        "Spacious luxury sedan",
        "Virtual cockpit",
        "High-end comfort",
      ],
      "image": "assets/images/audia6.webp",
    },
    {
      "name": "Jaguar XF",
      "price": "₹71.0 Lakh",
      "torque": "430 Nm",
      "bodyType": "Sedan",
      "safety": "5",
      "features": [
        "Elegant British design",
        "Powerful engine",
        "Premium interiors",
      ],
      "image": "assets/images/jaguar.webp",
    },

    // Electric
    {
      "name": "Tata Nexon EV",
      "price": "₹14.5 Lakh - ₹17.2 Lakh",
      "torque": "245 Nm",
      "bodyType": "SUV",
      "safety": "5",
      "features": [
        "Long range battery",
        "Fast charging support",
        "Spacious SUV design",
      ],
      "image": "assets/images/nexon.webp",
    },
    {
      "name": "MG ZS EV",
      "price": "₹22.9 Lakh - ₹26.5 Lakh",
      "torque": "280 Nm",
      "bodyType": "SUV",
      "safety": "5",
      "features": [
        "Premium interiors",
        "Large touchscreen infotainment",
        "Advanced driver assistance",
      ],
      "image": "assets/images/mg.webp",
    },
    {
      "name": "Hyundai Kona Electric",
      "price": "₹23.8 Lakh - ₹24.0 Lakh",
      "torque": "395 Nm",
      "bodyType": "SUV",
      "safety": "5",
      "features": [
        "High performance EV",
        "Long driving range",
        "Compact premium SUV",
      ],
      "image": "assets/images/kona.webp",
    },
    {
      "name": "BYD Atto 3",
      "price": "₹33.9 Lakh",
      "torque": "310 Nm",
      "bodyType": "SUV",
      "safety": "5",
      "features": [
        "Modern futuristic design",
        "Advanced battery tech",
        "Premium cabin experience",
      ],
      "image": "assets/images/BYD.webp",
    },
  ];

  int _currentIndex = 0;

  void navigateTo(String title) {
    Widget page;
    switch (title) {
      case "All":
        page = const all();
        break;
      case "Buy Car":
        page = const buycar();
        break;
      case "Sell Car":
      case "Sell ":
        page = const SellYourCarPage();
        break;
      case "Loans":
        page = const loans();
        break;
      case "Car Check":
        page = const carcheck();
        break;
      case "All new cars":
        page = const AllNewCars();
        break;
      case "Budget cars":
        page = const BudgetNewCars();
        break;
      case "Premium cars":
        page = const PremiumNewCars();
        break;
      case "Electric cars":
        page = const ElectricNewCars();
        break;
      case "Check Car Price":
        page = const CheckCarValuationPage();
        break;
      case "Scrap Your Car":
        page = const scrapyourcar();
        break;
      case "export car":
        page = const ExportCarPage();
        break;
      case "Car Loan":
        page = const NewCarLoanPage();
        break;
      case "Personal Loan":
        page = const PersonalLoanPage();
        break;
      case "Loan Against Car":
        page = const LoanAgainstCarPage();
        break;
      case "My Cars":
        page = const MyCarsPage();
        break;
      case "Account":
        page = const AccountPage();
        break;
      default:
        page = Scaffold(
          appBar: AppBar(title: Text(title)),
          body: Center(child: Text("Page for $title not implemented")),
        );
    }
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final filteredCars = allCars
        .where((car) =>
            car["name"].toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Container(
              color: Colors.deepPurple,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DropdownButton<String>(
                    value: selectedCity,
                    dropdownColor: Colors.white,
                    icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                    underline: const SizedBox(),
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                    items: cities
                        .map(
                          (city) => DropdownMenuItem(
                            value: city,
                            child: Text(city,
                                style:
                                    const TextStyle(color: Colors.black)),
                          ),
                        )
                        .toList(),
                    onChanged: (value) =>
                        setState(() => selectedCity = value!),
                  ),
                 GestureDetector(
  onTap: () async {
    final updatedUser = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => UserDetailsPage(
          name: userName,
          email: userEmail,
        ),
      ),
    );

    if (updatedUser != null) {
      setState(() {
        userName = updatedUser["name"];
        userEmail = updatedUser["email"];
      });
    }
  },
  child: const CircleAvatar(
    backgroundColor: Colors.white,
    child: Icon(Icons.person, color: Colors.deepPurple),
  ),
),
                ],
              ),
            ),

            // Search bar
            Container(
              color: Colors.deepPurple,
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: "Search by car name, brand...",
                  prefixIcon: Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
              ),
            ),

            // Search results
            if (searchQuery.isNotEmpty)
              SizedBox(
                height: 250,
                child: ListView(
                  children: filteredCars.map((car) {
                    return ListTile(
                      leading: Image.asset(
                        car["image"],
                        width: 60,
                        fit: BoxFit.cover,
                      ),
                      title: Text(car["name"]),
                      subtitle: Text(car["price"]),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => car_detail_screen(car: car),
                          ),
                        );
                      },
                    );
                  }).toList(),
                ),
              ),

            // Top navigation icons
            Container(
              color: Colors.deepPurple,
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _TabItem(
                      icon: Icons.apps,
                      label: "All",
                      onTap: () => navigateTo("All")),
                  _TabItem(
                      icon: Icons.directions_car,
                      label: "Buy Car",
                      onTap: () => navigateTo("Buy Car")),
                  _TabItem(
                      icon: Icons.sell,
                      label: "Sell Car",
                      onTap: () => navigateTo("Sell Car")),
                  _TabItem(
                      icon: Icons.account_balance_wallet,
                      label: "Loans",
                      onTap: () => navigateTo("Loans")),
                  _TabItem(
                      icon: Icons.check_circle,
                      label: "Car Check",
                      onTap: () => navigateTo("Car Check")),
                ],
              ),
            ),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SectionHeader("Buy New Cars"),
                    ImageGrid(
                      images: const [
                        "assets/images/allnewcars.png",
                        "assets/images/budgetnewcars.png",
                        "assets/images/premiumcars.png",
                        "assets/images/electricnewcars.png",
                      ],
                      labels: const [
                        "All new cars",
                        "Budget cars",
                        "Premium cars",
                        "Electric cars",
                      ],
                      onTap: navigateTo,
                    ),
                    const SectionHeader("Sell your Car"),
                    ImageGrid(
                      images: const [
                        "assets/images/sellyourcar.png",
                        "assets/images/checkcarvaluation.png",
                        "assets/images/scrapyourcar.png",
                        "assets/images/exportcar.png",
                      ],
                      labels: const [
                        "Sell ",
                        "Check Car Price",
                        "Scrap Your Car",
                        "export car"
                      ],
                      onTap: navigateTo,
                    ),
                    const SectionHeader("Get Loans"),
                    ImageGrid(
                      images: const [
                        "assets/images/newcarloan.png",
                        "assets/images/personalloan.png",
                        "assets/images/loanagainstcars.png",
                      ],
                      labels: const [
                        "Car Loan",
                        "Personal Loan",
                        "Loan Against Car",
                      ],
                      onTap: navigateTo,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() => _currentIndex = index);
          switch (index) {
            case 0:
              // Stay on Home, do not navigate to a non-existent "home_screen"
              break;
            case 1:
              navigateTo("Buy Car");
              break;
            case 2:
              navigateTo("Sell Car");
              break;
            case 3:
              navigateTo("My Cars");
              break;
            case 4:
              navigateTo("Account");
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.directions_car), label: "Buy Car"),
          BottomNavigationBarItem(icon: Icon(Icons.sell), label: "Sell Car"),
          BottomNavigationBarItem(
              icon: Icon(Icons.car_rental), label: "My Cars"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Account"),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _TabItem({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}

class ImageGrid extends StatelessWidget {
  final List<String> images;
  final List<String> labels;
  final Function(String) onTap;

  const ImageGrid({
    super.key,
    required this.images,
    required this.labels,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: List.generate(images.length, (index) {
        return GestureDetector(
          onTap: () => onTap(labels[index]),
          child: SizedBox(
            width: MediaQuery.of(context).size.width / 2 - 24, // 2-column layout
            height: 200,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                images[index],
                fit: BoxFit.fitWidth, // ensures full image is visible
              ),
            ),
          ),
        );
      }),
    );
  }
}

// Generic fallback page (used if no dedicated page is matched)
class SectionPage extends StatelessWidget {
  final String title;
  const SectionPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: Colors.deepPurple),
      body: Center(
        child: Text(
          "Welcome to $title",
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
class UserDetailsPage extends StatefulWidget {
  final String name;
  final String email;

  const UserDetailsPage({super.key, required this.name, required this.email});

  @override
  State<UserDetailsPage> createState() => _UserDetailsPageState();
}

class _UserDetailsPageState extends State<UserDetailsPage> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  bool isEditing = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.name);
    _emailController = TextEditingController(text: widget.email);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User Details"),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: Icon(isEditing ? Icons.check : Icons.edit),
            onPressed: () {
              if (isEditing) {
                Navigator.pop(context, {
                  "name": _nameController.text,
                  "email": _emailController.text,
                });
              } else {
                setState(() => isEditing = true);
              }
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              enabled: isEditing,
              
              decoration: const InputDecoration(labelText: "Name"),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _emailController,
              enabled: isEditing,
              decoration: const InputDecoration(labelText: "Email"),
            ),
          ],
        ),
      ),
    );
  }
}