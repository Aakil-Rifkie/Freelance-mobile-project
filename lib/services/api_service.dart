// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter_dotenv/flutter_dotenv.dart'; // For environment variables
// import 'package:flutter_secure_storage/flutter_secure_storage.dart'; // For secure storage
//
// class ApiService {
//   final String _baseUrl = dotenv.env['BASE_URL'] ?? ''; // Load BASE_URL from .env
//   final String _apiKey = dotenv.env['API_KEY'] ?? '';   // Load API_KEY from .env
//   final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
//
//   // Retrieve Auth Token securely
//   Future<String?> _getAuthToken() async {
//     return await _secureStorage.read(key: 'accessToken');
//   }
//
//   // Generalized GET Request with requiredAuthToken parameter
//   Future<dynamic> get(String path, {Map<String, String>? queryParams, bool requiredAuthToken = false}) async {
//     final String url = _buildUrl(path, queryParams);
//     String? authToken;
//
//     if (requiredAuthToken) {
//       authToken = await _getAuthToken();
//       if (authToken == null) {
//         throw Exception('Auth token is required but not available.');
//       }
//     }
//
//     try {
//       final response = await http.get(
//         Uri.parse(url),
//         headers: {
//           'ApiKey': _apiKey,
//           if (authToken != null) 'Authorization': 'Bearer $authToken',
//         },
//       );
//
//       if (response.statusCode == 200) {
//         return json.decode(response.body); // Parse and return the JSON response
//       } else {
//         throw Exception('GET request failed. Status Code: ${response.statusCode}');
//       }
//     } catch (e) {
//       throw Exception('Error during GET request: $e');
//     }
//   }
//
//   // Generalized POST Request with requiredAuthToken parameter
//   Future<dynamic> post(String path, Map<String, dynamic> body, {bool requiredAuthToken = false}) async {
//     final String url = '$_baseUrl$path';
//     String? authToken;
//
//     if (requiredAuthToken) {
//       authToken = await _getAuthToken();
//       if (authToken == null) {
//         throw Exception('Auth token is required but not available.');
//       }
//     }
//
//     try {
//       final response = await http.post(
//         Uri.parse(url),
//         headers: {
//           'ApiKey': _apiKey,
//           'Content-Type': 'application/json',
//           if (authToken != null) 'Authorization': 'Bearer $authToken',
//         },
//         body: json.encode(body),
//       );
//
//       if (response.statusCode == 200 || response.statusCode == 201) {
//         return json.decode(response.body); // Parse and return the JSON response
//       } else {
//         throw Exception('POST request failed. Status Code: ${response.statusCode}');
//       }
//     } catch (e) {
//       throw Exception('Error during POST request: $e');
//     }
//   }
//
//   // Helper method to build a URL with query parameters
//   String _buildUrl(String path, Map<String, String>? queryParams) {
//     final String url = '$_baseUrl$path';
//     if (queryParams == null || queryParams.isEmpty) return url;
//
//     final uri = Uri.parse(url).replace(queryParameters: queryParams);
//     return uri.toString();
//   }
// }

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../enums/httpMethod.dart';

class ApiService {
  final String _baseUrl = dotenv.env['BASE_URL'] ?? ''; // Load BASE_URL from .env
  final String _apiKey = dotenv.env['API_KEY'] ?? '';   // Load API_KEY from .env
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  // Retrieve Auth Token securely
  Future<String?> _getAccessToken() async {
    return await _secureStorage.read(key: 'accessToken');
  }

  // Generalized HTTP Request
  Future<dynamic> request(
      HttpMethod method,
      String path, {
        Map<String, dynamic>? body,
        Map<String, String>? queryParams,
        bool requiredAuthToken = false,
      }) async {
    final String url = _buildUrl(path, queryParams);
    String? authToken;

    if (requiredAuthToken) {
      authToken = await _getAccessToken();
      if (authToken == null) {
        throw Exception('Auth token is required but not available.');
      }
    }

    try {
      // Set headers
      final headers = {
        'ApiKey': _apiKey,
        'Content-Type': 'application/json',
        if (authToken != null) 'Authorization': 'Bearer $authToken',
      };

      print('Request URL: $url');
      print('Request Headers: $headers');
      print('Request Body: $body');


      // Handle request based on method
      late http.Response response;
      switch (method) {
        case HttpMethod.get:
          response = await http.get(Uri.parse(url), headers: headers);
          break;
        case HttpMethod.post:
          response = await http.post(Uri.parse(url), headers: headers, body: json.encode(body));
          break;
        default:
          throw Exception('Unsupported HTTP method: $method');
      }

      print('Response Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
      // Parse and return response
      if (response.statusCode == 200 || response.statusCode == 201) {
        return json.decode(response.body);
      } else {
        throw Exception('${method.name} request failed. Status Code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error during ${method.name} request: $e');
    }
  }

  // Generalized GET Request
  Future<dynamic> get(String path, {Map<String, String>? queryParams, bool requiredAuthToken = false}) {
    return request(HttpMethod.get, path, queryParams: queryParams, requiredAuthToken: requiredAuthToken);
  }

  // Generalized POST Request
  Future<dynamic> post(String path, Map<String, dynamic> body, {bool requiredAuthToken = false}) {
    return request(HttpMethod.post, path, body: body, requiredAuthToken: requiredAuthToken);
  }

  // Helper method to build a URL with query parameters
  String _buildUrl(String path, Map<String, String>? queryParams) {
    final String url = '$_baseUrl/api$path';
    if (queryParams == null || queryParams.isEmpty) return url;

    final uri = Uri.parse(url).replace(queryParameters: queryParams);
    return uri.toString();
  }
}