import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'feed.dart';
import 'login_page.dart';

void main() async {
  // 1. This line is required whenever you use 'await' before runApp()
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Open the phone's local storage
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  // 3. Look for our saved token (or userId in this case)
  final String? token = prefs.getString('auth_token');

  // 4. Start the app!
  runApp(MaterialApp(
    // If token is NOT null, go to FeedScreen. Otherwise, go to LoginPage.
    home: token != null ? const FeedScreen() : const LoginPage(),
    debugShowCheckedModeBanner: false,
  ));
}