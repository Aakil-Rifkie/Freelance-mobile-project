import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:employee_self_service/screens/LanguagePage.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class WrapperScreen extends StatefulWidget {
  const WrapperScreen({super.key});

  @override
  _WrapperScreenState createState() => _WrapperScreenState();
}

class _WrapperScreenState extends State<WrapperScreen> {
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkTokens();
    });
  }


  Future<void> _checkTokens() async {
    try {
      // Retrieve tokens from secure storage
      final String? accessToken = await _secureStorage.read(key: 'accessToken');
      final String? refreshToken = await _secureStorage.read(key: 'refreshToken');

      if (!mounted) return;  // Add this check for safety

      // Only go to HomeScreen if BOTH tokens exist and are not empty
      if (accessToken != null && accessToken.isNotEmpty &&
          refreshToken != null && refreshToken.isNotEmpty) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      } else {
        // If either token is missing or empty, go to LanguagePage
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LanguagePage()),
        );
      }
    } catch (e) {
      if (!mounted) return;  // Add this check for safety

      // Show error if something goes wrong
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error checking tokens: $e')),
      );

      // Default to LanguagePage in case of any errors
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LanguagePage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show a loading indicator while checking tokens
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}