import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:travel/pages/login.dart';
import 'package:travel/screens/categories_screens.dart';

class AppDrawer extends StatelessWidget {
  final String userName;
  final String userEmail;

  const AppDrawer({
    super.key,
    required this.userName,
    required this.userEmail,
  });

  ListTile _buildItem(String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, size: 30, color: Colors.black),
      title: Text(
        title,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // ----------- HEADER -----------
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Colors.blueGrey),
            accountName: Text(
              "Bonjour, $userName",
              style: const TextStyle(fontSize: 18),
            ),
            accountEmail: Text(
              userEmail,
              style: const TextStyle(fontSize: 14),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Text(
                userName.isNotEmpty ? userName[0].toUpperCase() : '?',
                style: const TextStyle(fontSize: 28, color: Colors.blueGrey),
              ),
            ),
          ),

          // ----------- NAVIGATION ITEMS -----------
          _buildItem(
            "RA7Allat",
            Icons.card_travel,
            () {
              Navigator.of(context).pop();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CategoriesScreens(),
                ),
              );
            },
          ),

          const SizedBox(height: 20),

          const Divider(),

          // ----------- LOGOUT BUTTON -----------
          _buildItem(
            "Logout",
            Icons.logout,
            () async {
              await FirebaseAuth.instance.signOut();

              // On ferme le drawer avant de quitter
              Navigator.of(context).pop();

              // Redirection vers LoginPage
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
