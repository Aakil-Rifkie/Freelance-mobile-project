import 'package:flutter/material.dart';
import 'package:employee_self_service/models/translation.dart';

class NewHRScreen extends StatefulWidget {
  @override
  _NewHRScreenState createState() => _NewHRScreenState();
}

class _NewHRScreenState extends State<NewHRScreen> {
  String selectedRequestType = '';
  String selectedPriority = '';
  String selectedDate = '';
  TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    bool isArabic = Translation.currentLanguage == 'ar';
    TextDirection textDirection = isArabic ? TextDirection.rtl : TextDirection.ltr;
    TextAlign textAlign = isArabic ? TextAlign.right : TextAlign.left;

    return Directionality(
      textDirection: textDirection,
      child: Scaffold(
        appBar: AppBar(
          title: Text(Translation.getText('newHrRequest')),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                Translation.getText('selectRequestType'),
                textAlign: textAlign,
              ),
              DropdownButton<String>(
                isExpanded: true,
                value: selectedRequestType.isEmpty ? null : selectedRequestType,
                hint: Text(Translation.getText('selectRequestType')),
                onChanged: (String? value) {
                  setState(() {
                    selectedRequestType = value!;
                  });
                },
                items: [
                  DropdownMenuItem(
                    value: 'employmentLetter',
                    child: Text(Translation.getText('employmentLetter')),
                  ),
                  DropdownMenuItem(
                    value: 'employmentVerification',
                    child: Text(Translation.getText('employmentVerification')),
                  ),
                  DropdownMenuItem(
                    value: 'bankLetter',
                    child: Text(Translation.getText('bankLetter')),
                  ),
                ],
              ),
              SizedBox(height: 16.0),
              Text(
                Translation.getText('priority'),
                textAlign: textAlign,
              ),
              DropdownButton<String>(
                isExpanded: true,
                value: selectedPriority.isEmpty ? null : selectedPriority,
                hint: Text(Translation.getText('selectPriority')),
                onChanged: (String? value) {
                  setState(() {
                    selectedPriority = value!;
                  });
                },
                items: [
                  DropdownMenuItem(
                    value: 'high',
                    child: Text(Translation.getText('high')),
                  ),
                  DropdownMenuItem(
                    value: 'medium',
                    child: Text(Translation.getText('medium')),
                  ),
                  DropdownMenuItem(
                    value: 'low',
                    child: Text(Translation.getText('low')),
                  ),
                ],
              ),
              SizedBox(height: 16.0),
              Text(
                Translation.getText('description'),
                textAlign: textAlign,
              ),
              TextField(
                controller: descriptionController,
                textAlign: textAlign,
                decoration: InputDecoration(
                  hintText: Translation.getText('enterDescription'),
                ),
              ),
              SizedBox(height: 16.0),
              Text(
                Translation.getText('selectDate'),
                textAlign: textAlign,
              ),
              TextField(
                readOnly: true,
                textAlign: textAlign,
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2101),
                  );
                  if (pickedDate != null) {
                    setState(() {
                      selectedDate = pickedDate.toString().split(' ')[0];
                    });
                  }
                },
                decoration: InputDecoration(
                  hintText: selectedDate.isEmpty
                      ? Translation.getText('chooseDate')
                      : selectedDate,
                ),
              ),
              SizedBox(height: 24.0),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    if (selectedRequestType.isEmpty) {
                      showErrorDialog(Translation.getText('pleaseSelectType'));
                    } else if (selectedPriority.isEmpty) {
                      showErrorDialog(Translation.getText('pleaseSelectPriority'));
                    } else if (descriptionController.text.isEmpty) {
                      showErrorDialog(Translation.getText('pleaseEnterDescription'));
                    } else if (selectedDate.isEmpty) {
                      showErrorDialog(Translation.getText('pleaseSelectDate'));
                    } else {
                      // Submit request
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(Translation.getText('requestSubmitted'))),
                      );
                    }
                  },
                  child: Text(Translation.getText('submitRequest')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(Translation.getText('unknownError')),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(Translation.getText('close')),
            ),
          ],
        );
      },
    );
  }
}
