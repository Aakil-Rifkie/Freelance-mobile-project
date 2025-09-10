import 'package:employee_self_service/screens/LanguagePage.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart'; // For secure storage
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

import 'api_service.dart';

class AuthenticationService {
  final ApiService _apiService = ApiService(); // Instance of ApiService
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  // Login method
  Future<void> login(String userName, String password) async {
    try {
      final response = await _apiService.post(
        '/Identity/Login',
        {
          'userName': userName,
          'password': password,
        },
        requiredAuthToken: false, // No token needed for login
      );

      if(response['errors'].length > 0) {
        throw Exception(response['errors']);
      }

      // Save tokens securely
      if (response['accessToken'] != null) {
        String authToken = response['accessToken'];
        decodeAndSaveToken(authToken);
        await _secureStorage.write(key: 'accessToken', value: authToken);
      }
      if (response['refreshToken'] != null) {
        String refreshToken = response['refreshToken'];
        await _secureStorage.write(key: 'refreshToken', value: refreshToken);
      }

      print('Login successful');
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  Future<void> decodeAndSaveToken(String authToken) async {
    try {
      // Decode the auth token
      Map<String, dynamic> decodedToken = JwtDecoder.decode(authToken);

      // Get an instance of SharedPreferences
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      // Specify the keys you want to extract from the token
      List<Map<String, String>> keys = [
        {'key': 'empid', 'saveIn': 'employeeId'},
        {'key': 'email', 'saveIn': 'email'},
      ];

      // Loop through the provided keys and save each in SharedPreferences
      for (Map<String, String> keyMap in keys) {
        final String? tokenKey = keyMap['key'];
        final String? saveKey = keyMap['saveIn'];

        if (tokenKey != null && saveKey != null && decodedToken.containsKey(tokenKey)) {
          final value = decodedToken[tokenKey];

          // Save the value based on its type
          if (value is String) {
            await prefs.setString(saveKey, value);
          } else if (value is int) {
            await prefs.setInt(saveKey, value);
          } else if (value is double) {
            await prefs.setDouble(saveKey, value);
          } else if (value is bool) {
            await prefs.setBool(saveKey, value);
          } else if (value is List) {
            // For lists, store them as a JSON string
            await prefs.setString(saveKey, value.join(','));
          } else {
            // Handle unexpected types gracefully
            throw Exception('Unsupported type for key: $tokenKey');
          }
        } else {
          print('Key "$tokenKey" not found in the token or missing saveIn.');
        }
      }

      print('Token data saved successfully!');
    } catch (e) {
      throw Exception('Failed to decode and save token: $e');
    }
  }

  // Register method
  Future<void> register(String employeeId, String language, String password, String email, String phoneNumber,
      {bool isUserShouldChangePassword = true}
      ) async {
    try {
      final response = await _apiService.post(
        '/Identity/Register',
        {
          "empId": employeeId,
          "language": language,
          "password": password,
          "emailAddress": email,
          "phoneNumber": phoneNumber,
          "isUserShouldChangePassword": isUserShouldChangePassword,
        },
        requiredAuthToken: false, // No token needed for registration
      );

      print('Registration successful: $response');
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  // Refresh token method
  Future<void> refreshToken() async {
    try {
      // Retrieve the refresh token from secure storage
      final refreshToken = await _secureStorage.read(key: 'refreshToken');
      if (refreshToken == null) {
        throw Exception('Refresh token is not available.');
      }

      final response = await _apiService.post(
        '/Identity/Refresh',
        {
          'refresh_token': refreshToken,
        },
        requiredAuthToken: false, // No auth token needed for refreshing
      );

      // Save tokens securely
      if (response['accessToken'] != null) {
        await _secureStorage.write(key: 'accessToken', value: response['accessToken']);
      }
      if (response['refreshToken'] != null) {
        await _secureStorage.write(key: 'refreshToken', value: response['refreshToken']);
      }

      print('Token refreshed successfully');
    } catch (e) {
      throw Exception('Token refresh failed: $e');
    }
  }

  // Logout method (optional)
  Future<void> logout(BuildContext context) async {
    try {
      await _secureStorage.delete(key: 'accessToken');
      await _secureStorage.delete(key: 'refreshToken');
      // Navigate to the LoginScreen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LanguagePage()),
      );

      print('Logged out successfully');
    } catch (e) {
      throw Exception('Logout failed: $e');
    }
  }

  Future<void> sendOtp(String employeeId) async {
    try {
      // Print the full URL for debugging
      print('Sending OTP to: $employeeId');

      final response = await _apiService.get(
        '/Helpers/SendOtp/$employeeId',
        requiredAuthToken: false,
      );

      print('Send OTP Response: $response');
      return;
    } catch (e) {
      print('Error sending OTP: $e');
      throw Exception('Failed to send OTP. Please try again.');
    }
  }

  Future<bool> verifyOtp(String employeeId, String otp) async {
    try {
      // Using POST method as per Swagger
      final response = await _apiService.post(
        '/Helpers/VerifyOtp',
        {
          'username': employeeId,
          'otp': otp
        },
        requiredAuthToken: false,
      );

      print('Verify OTP Response: $response');

      if (response == null) return false;

      // Handle different possible response formats
      if (response is bool) return response;
      if (response is Map) return response['isValid'] == true;
      if (response is String) return response.toLowerCase() == 'true';

      return false;
    } catch (e) {
      print('Error verifying OTP: $e');
      throw Exception('Failed to verify OTP. Please try again.');
    }
  }
}