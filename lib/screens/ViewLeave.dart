import 'package:flutter/material.dart';
import '../models/translation.dart'; // Import translation file

class MyLeavesScreen extends StatelessWidget {
  const MyLeavesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: Translation.currentLanguage == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(Translation.getText('myLeaves')),
          shadowColor: Colors.black.withOpacity(0.2),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                Translation.getText('leaveHistory'),
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 5,
                itemBuilder: (context, index) => LeaveHistoryCard(index: index),
              ),
              const SizedBox(height: 30),
              Center(
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/'),
                  child: Text(Translation.getText('backToApplyLeave')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LeaveHistoryCard extends StatelessWidget {
  final int index;

  const LeaveHistoryCard({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        title: Text(
          Translation.getText('leave') + ' ${index + 1}',
          style: const TextStyle(color: Colors.black),
        ),
        subtitle: Text(
          '${Translation.getText('type')}: ${Translation.getText('sickLeave')}\n${Translation.getText('status')}: ${Translation.getText('approved')}',
          style: const TextStyle(color: Colors.black87),
        ),
        trailing: const Icon(
          Icons.check_circle,
          color: Colors.green,
        ),
      ),
    );
  }
}
