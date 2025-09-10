import 'package:flutter/material.dart';
import 'package:employee_self_service/models/translation.dart';

class LeaveBalancesScreen extends StatelessWidget {
  const LeaveBalancesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: Translation.currentLanguage == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr, // Directionality based on language
      child: Scaffold(
        appBar: AppBar(
          title: Text(Translation.getText('leaveBalances')),
          shadowColor: Colors.black.withOpacity(0.2),
        ),
        body: ListView(
          padding: const EdgeInsets.all(20.0),
          children: [
            LeaveBalanceCard(title: Translation.getText('annualLeave'), remaining: 33),
            LeaveBalanceCard(title: Translation.getText('casualLeave'), remaining: 3),
            LeaveBalanceCard(title: Translation.getText('condolenceForeign'), remaining: 5),
            LeaveBalanceCard(title: Translation.getText('condolenceLocal'), remaining: 3),
            LeaveBalanceCard(title: Translation.getText('hajjLeave'), remaining: 14),
            LeaveBalanceCard(title: Translation.getText('sickLeave'), remaining: 10),
            LeaveBalanceCard(title: Translation.getText('sickLeaveHalf'), remaining: 30),
            LeaveBalanceCard(title: Translation.getText('unpaidLeave'), remaining: 20),
          ],
        ),
      ),
    );
  }
}

class LeaveBalanceCard extends StatelessWidget {
  final String title;
  final int remaining;

  const LeaveBalanceCard({
    super.key,
    required this.title,
    required this.remaining,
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
          title,
          style: const TextStyle(color: Colors.black),
        ),
        trailing: Text(
          '${Translation.getText('remaining')}: $remaining',
          style: const TextStyle(color: Colors.black),
        ),
      ),
    );
  }
}
