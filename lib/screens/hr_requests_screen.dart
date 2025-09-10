import 'package:flutter/material.dart';
import 'dart:ui' as ui;  // Import dart:ui for ui.TextDirection
import '../models/translation.dart';  // Import translation file

class HRRequestsScreen extends StatefulWidget {
  const HRRequestsScreen({Key? key}) : super(key: key);

  @override
  _HRRequestsScreenState createState() => _HRRequestsScreenState();
}

class _HRRequestsScreenState extends State<HRRequestsScreen> {
  List<dynamic> documentRequests = [
    {'id': '1', 'type': 'Leave', 'dueDate': '2025-01-20', 'status': 'Pending'},
    {'id': '2', 'type': 'Sick Leave', 'dueDate': '2025-01-25', 'status': 'Approved'},
    {'id': '3', 'type': 'Vacation', 'dueDate': '2025-02-01', 'status': 'Denied'},
  ];
  bool isLoading = false;
  String? searchQuery;

  List<dynamic> get filteredRequests {
    if (searchQuery == null || searchQuery!.isEmpty) {
      return documentRequests;
    }
    return documentRequests
        .where((request) => (request['type'] ?? '').toLowerCase().contains(searchQuery!.toLowerCase()))
        .toList();
  }

  void navigateToDetails(dynamic request) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RequestDetailsScreen(request: request),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Translation.getText('hrRequests')),  // Using localized title
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                isLoading = !isLoading;
              });
            },
          ),
        ],
      ),
      body: Directionality(
        textDirection: Translation.currentLanguage == 'ar'
            ? ui.TextDirection.rtl  // Use ui.TextDirection.rtl for Arabic
            : ui.TextDirection.ltr,  // Use ui.TextDirection.ltr for other languages
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: Translation.getText('searchByType'),  // Using localized search hint
                  prefixIcon: const Icon(Icons.search),
                  border: const OutlineInputBorder(),
                ),
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
              ),
            ),
            Expanded(
              child: isLoading
                  ? Center(child: Text(Translation.getText('loading')))  // Using loading text
                  : filteredRequests.isEmpty
                  ? Center(child: Text(Translation.getText('noRequestsFound')))  // Using no requests found text
                  : RefreshIndicator(
                onRefresh: () async {
                  setState(() {
                    isLoading = true;
                  });
                  await Future.delayed(const Duration(seconds: 2));
                  setState(() {
                    isLoading = false;
                  });
                },
                child: ListView.builder(
                  itemCount: filteredRequests.length,
                  itemBuilder: (context, index) {
                    final request = filteredRequests[index];
                    return GestureDetector(
                      onTap: () => navigateToDetails(request),
                      child: _buildHRRequestCard(
                        id: request['id'] ?? 'N/A',
                        type: request['type'] ?? 'N/A',
                        dueDate: request['dueDate'] ?? 'N/A',
                        status: request['status'] ?? 'N/A',
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHRRequestCard({required String id, required String type, required String dueDate, required String status}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(Translation.getText('id') + ': $id', style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(Translation.getText('type') + ': $type'),
          Text(Translation.getText('dueDate') + ': $dueDate'),
          Text(Translation.getText('status') + ': $status'),
        ],
      ),
    );
  }
}

class RequestDetailsScreen extends StatelessWidget {
  final dynamic request;

  const RequestDetailsScreen({Key? key, required this.request}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Translation.getText('requestDetails') + ' ${request['id']}'),  // Using localized title with dynamic data
      ),
      body: Directionality(
        textDirection: Translation.currentLanguage == 'ar'
            ? ui.TextDirection.rtl  // Use ui.TextDirection.rtl for Arabic
            : ui.TextDirection.ltr,  // Use ui.TextDirection.ltr for other languages
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(Translation.getText('id') + ': ${request['id']}', style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(Translation.getText('type') + ': ${request['type']}'),
              Text(Translation.getText('dueDate') + ': ${request['dueDate']}'),
              Text(Translation.getText('status') + ': ${request['status']}'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(Translation.getText('backToRequests')),  // Using localized back button text
              ),
            ],
          ),
        ),
      ),
    );
  }
}
