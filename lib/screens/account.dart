import 'package:flutter/material.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  String userName = "Ganesh";
  String userEmail = "ganesh@example.com";

  void _editProfile() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditProfilePage(
          name: userName,
          email: userEmail,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        userName = result["name"];
        userEmail = result["email"];
      });
    }
  }

  void _openDetail(String title, String detail) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPage(title: title, detail: detail),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Account"),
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
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Profile Section
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.deepPurple,
                      child: Icon(Icons.person, size: 60, color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      userName,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      userEmail,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: _editProfile,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      icon: const Icon(Icons.edit, color: Colors.white),
                      label: const Text(
                        "Edit Profile",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Account Options
            _AccountOption(
              icon: Icons.settings,
              title: "Settings",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsPage()),
                );
              },
            ),
            _AccountOption(
              icon: Icons.history,
              title: "Order History",
              onTap: () => _openDetail(
                "Order History",
                "Last order placed on 18 Oct 2025\nOrder ID: #ORD12345\nStatus: Delivered",
              ),
            ),
            _AccountOption(
              icon: Icons.favorite,
              title: "Wishlist",
              onTap: () => _openDetail(
                "Wishlist",
                "Items (3):\n• BMW 3 Series\n• Tata Nexon EV\n• Audi A6",
              ),
            ),
            _AccountOption(
              icon: Icons.payment,
              title: "Payment Methods",
              onTap: () => _openDetail(
                "Payment Methods",
                "Saved Cards:\n• **** **** **** 1234 (Visa)\n• **** **** **** 5678 (Mastercard)",
              ),
            ),
            _AccountOption(
              icon: Icons.notifications,
              title: "Notifications",
              onTap: () => _openDetail(
                "Notifications",
                "Last notification: 20 Oct 2025, 9:30 AM\nType: Order Update",
              ),
            ),
            _AccountOption(
              icon: Icons.privacy_tip,
              title: "Privacy & Security",
              onTap: () => _openDetail(
                "Privacy & Security",
                "Password last changed: 10 Oct 2025\n2FA: Enabled",
              ),
            ),
            _AccountOption(
              icon: Icons.help,
              title: "Help & Support",
              onTap: () => _openDetail(
                "Help & Support",
                "Ticket #SUP98765\nOpened: 15 Oct 2025\nStatus: Resolved",
              ),
            ),
            _AccountOption(
              icon: Icons.logout,
              title: "Logout",
              onTap: () => _openDetail(
                "Logout",
                "You have been logged out at 6:45 PM, 22 Oct 2025.",
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _AccountOption({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 2,
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple),
        title: Text(title, style: const TextStyle(fontSize: 16)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}

// Edit Profile Page
class EditProfilePage extends StatefulWidget {
  final String name;
  final String email;

  const EditProfilePage({super.key, required this.name, required this.email});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;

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

  void _saveProfile() {
    Navigator.pop(context, {
      "name": _nameController.text,
      "email": _emailController.text,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _saveProfile,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
          ],
        ),
      ),
    );
  }
}

// Settings Page (real-feel options)
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  void _openSetting(BuildContext context, String title, String detail) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPage(title: title, detail: detail),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView(
        children: [
          _SettingTile(
            icon: Icons.dark_mode,
            title: "Dark Mode",
            subtitle: "Enabled on 22 Oct 2025",
            onTap: () => _openSetting(
              context,
              "Dark Mode",
              "Dark Mode toggled on 22 Oct 2025 at 6:45 PM.",
            ),
          ),
          _SettingTile(
            icon: Icons.notifications,
            title: "Notifications",
            subtitle: "Last updated: 20 Oct 2025",
            onTap: () => _openSetting(
              context,
              "Notifications",
              "Notifications customized on 20 Oct 2025 at 9:30 AM.",
            ),
          ),
          _SettingTile(
            icon: Icons.language,
            title: "Language",
            subtitle: "English (Updated 15 Oct 2025)",
            onTap: () => _openSetting(
              context,
              "Language",
              "Language set to English on 15 Oct 2025.",
            ),
          ),
          _SettingTile(
            icon: Icons.security,
            title: "Security",
            subtitle: "Password changed: 10 Oct 2025",
            onTap: () => _openSetting(
              context,
              "Security",
              "Password changed on 10 Oct 2025 at 11:15 AM.",
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SettingTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}

// Reusable detail page
class DetailPage extends StatelessWidget {
  final String title;
  final String detail;

  const DetailPage({super.key, required this.title, required this.detail});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Text(
          detail,
          style: const TextStyle(fontSize: 18),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}