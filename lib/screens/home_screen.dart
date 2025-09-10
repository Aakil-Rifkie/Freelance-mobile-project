import 'package:employee_self_service/screens/LeaveBalance.dart';
import 'package:employee_self_service/screens/ViewLeave.dart';
import 'package:employee_self_service/services/authentication_service.dart';
import 'package:flutter/material.dart';
import 'package:employee_self_service/screens/NewHRrequests.dart';
import 'package:employee_self_service/models/translation.dart';
import 'hr_requests_screen.dart';
import 'ApplyLeave.dart';
import 'my_benefits_screen.dart';
import 'payslip_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthenticationService _authenticationService = AuthenticationService();

  void _logout(BuildContext context) async {
    await _authenticationService.logout(context);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: Translation.currentLanguage == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(Translation.getText('Title')),
          automaticallyImplyLeading: false,
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                _logout(context);
              },
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: Translation.currentLanguage == 'ar'
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
            children: [
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: Translation.currentLanguage == 'ar'
                        ? CrossAxisAlignment.end
                        : CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Mohamad Imad Darwiche',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'MAZ 00001',
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Business Support & IT Manager\n  IT',
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'bepabo4518@bawsny.com',
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10.0,
                  mainAxisSpacing: 10.0,
                  children: [
                    _buildGridItem(
                        Translation.getText('Leaves'), Icons.calendar_today,
                        context, null, true), // Set isLeaves to true
                    _buildGridItem(Translation.getText('HR Requests'),
                        Icons.question_answer, context, null, false),
                    _buildGridItem(
                        Translation.getText('Benefits'), Icons.info, context,
                        const MyBenefitsScreen(), false),
                    _buildGridItem(
                        Translation.getText('Payslip'), Icons.receipt, context,
                        const PayslipScreen(), false),
                    _buildGridItem(
                        Translation.getText('Settings'), Icons.settings,
                        context, const SettingsScreen(), false),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGridItem(String title, IconData icon, BuildContext context,
      Widget? screen, bool isLeaves) {
    return GestureDetector(
      onTap: () {
        if (isLeaves) {
          _showLeavesPopup(context);
        } else if (title == Translation.getText('HR Requests')) {
          _showHRRequestsPopup(context);
        } else {
          if (screen != null) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => screen),
            );
          }
        }
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.blue),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLeavesPopup(BuildContext context) {
    final double screenWidth = MediaQuery
        .of(context)
        .size
        .width;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Container(
          width: screenWidth,
          height: 330.0, // Increased height to accommodate third button
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(
                      Icons.calendar_today, size: 40, color: Colors.blue),
                  const SizedBox(height: 10),
                  Text(
                    Translation.getText('Leaves'),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ApplyLeaveScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF32415e),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  minimumSize: Size(screenWidth - 32, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  Translation.getText('ApplyLeave'),
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MyLeavesScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF32415e),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  minimumSize: Size(screenWidth - 32, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  Translation.getText('ViewLeave'),
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LeaveBalancesScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF32415e),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  minimumSize: Size(screenWidth - 32, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  Translation.getText('LeaveBalance'),
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showHRRequestsPopup(BuildContext context) {
    final double screenWidth = MediaQuery
        .of(context)
        .size
        .width;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Container(
          width: screenWidth,
          height: 270.0, // Increased height to avoid overflow
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(
                      Icons.question_answer, size: 40, color: Colors.blue),
                  const SizedBox(height: 10),
                  Text(
                    Translation.getText('HR Requests'),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => NewHRScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF32415e),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  minimumSize: Size(screenWidth - 32, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  Translation.getText('newHrRequest'),
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const HRRequestsScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF32415e),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  minimumSize: Size(screenWidth - 32, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  Translation.getText('viewRequest'),
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}