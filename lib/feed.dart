import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_page.dart'; // Make sure this matches your login page filename!

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  // ==========================================
  // --- LOGOUT FUNCTION ---
  // ==========================================
  Future<void> _logout(BuildContext context) async {
    // 1. Open local storage
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    // 2. Delete the saved token (tearing off the VIP wristband)
    await prefs.remove('auth_token');

    if (!context.mounted) return;

    // 3. Send the user back to the Login Page
    // We use pushAndRemoveUntil so they can't press the "Back" button to return to the feed!
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Feed"),
        centerTitle: true,
        // The 'actions' array places widgets in the top right corner of the AppBar
        actions: [
          IconButton(
            icon: const Icon(Icons.logout), // A standard door/arrow logout icon
            tooltip: 'Logout',
            onPressed: () => _logout(context), // Call the logout function when tapped
          ),
        ],
      ),
      body: Center(
        child: Container(
          color: Colors.yellow,
          padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 20.0),
          child: const Text(
            "MNC Codknox",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}