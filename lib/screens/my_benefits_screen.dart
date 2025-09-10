import 'package:flutter/material.dart';
import 'package:employee_self_service/services/d365_service.dart';
import 'package:employee_self_service/models/translation.dart';

class MyBenefitsScreen extends StatefulWidget {
  const MyBenefitsScreen({super.key});

  @override
  _MyBenefitsScreenState createState() => _MyBenefitsScreenState();
}

class _MyBenefitsScreenState extends State<MyBenefitsScreen> {
  final D365Service _d365Service = D365Service();
  List<dynamic> _benefits = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchBenefits();
  }

  Future<void> _fetchBenefits() async {
    try {
      final response = await _d365Service.getBenefitsInformation();
      setState(() {
        _benefits = response; // Store the list of benefits
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load benefits: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: Translation.currentLanguage == 'ar' ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(title: Text(Translation.getText('myBenefits'))), // This uses the translation
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _benefits.isEmpty
            ? const Center(child: Text('No benefits available'))
            : ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: _benefits.length,
          itemBuilder: (context, index) {
            final benefit = _benefits[index];
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      benefit['key'] ?? 'N/A', // Display the benefit key
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      benefit['value'] ?? '0', // Display the benefit value
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
