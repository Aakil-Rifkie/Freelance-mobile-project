import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:ui' as ui;  // Import dart:ui for ui.TextDirection
import '../models/translation.dart'; // Import translation file

class ApplyLeaveScreen extends StatefulWidget {
  const ApplyLeaveScreen({super.key});

  @override
  _ApplyLeaveScreenState createState() => _ApplyLeaveScreenState();
}

class _ApplyLeaveScreenState extends State<ApplyLeaveScreen> {
  final _notesController = TextEditingController();
  String? _leaveType;
  DateTime? _startDate;
  DateTime? _endDate;

  final List<String> _leaveTypes = [
    'Annual Leave 25 Days',
    'Carry Forward Leaves',
    'Casual Leave 3 Days',
    'Condolence Foreign 5 Days',
    'Condolence Local 3 Days',
    'Hajj Leave',
    'Marriage Leave',
    'Maternity 50 Days',
    'Sick Leave',
    'Sick Leave Half 10 Days',
    'Unpaid Leave',
  ];

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(bool isStartDate) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      setState(() {
        if (isStartDate) {
          _startDate = pickedDate;
        } else {
          _endDate = pickedDate;
        }
      });
    }
  }

  void _submitForApproval() {
    if (_leaveType == null || _startDate == null || _endDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(Translation.getText('fillRequiredFields'))),
      );
      return;
    }
    // Add your submit logic here
    print('Submitted for approval');
  }

  Widget _buildLeaveTypeDropdown() {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(labelText: Translation.getText('leaveType')),
      value: _leaveType,
      items: _leaveTypes.map((leave) {
        return DropdownMenuItem(value: leave, child: Text(leave));
      }).toList(),
      onChanged: (value) => setState(() => _leaveType = value),
    );
  }

  Widget _buildDateField(bool isStartDate) {
    return TextFormField(
      readOnly: true,
      decoration: InputDecoration(
        labelText: isStartDate
            ? Translation.getText('startDate')
            : Translation.getText('endDate'),
        suffixIcon: Icon(Icons.calendar_today),
      ),
      onTap: () => _selectDate(isStartDate),
      controller: TextEditingController(
        text: isStartDate
            ? (_startDate != null
            ? DateFormat('yyyy-MM-dd').format(_startDate!)
            : '')
            : (_endDate != null ? DateFormat('yyyy-MM-dd').format(_endDate!) : ''),
      ),
    );
  }

  Widget _buildNotesField() {
    return TextField(
      controller: _notesController,
      decoration: InputDecoration(labelText: Translation.getText('notes')),
      maxLines: 4,
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () => print('Saved draft'),
            child: Text(Translation.getText('saveDraft')),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ElevatedButton(
            onPressed: _submitForApproval,
            child: Text(Translation.getText('submitForApproval')),
          ),
        ),
      ],
    );
  }

  Widget _buildRemainingDays() {
    return Text(
      '${Translation.getText('remainingDays')} 0',
      style: TextStyle(fontSize: 16),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Translation.getText('applyLeave')),
      ),
      body: Directionality(
        textDirection: Translation.currentLanguage == 'ar'
            ? ui.TextDirection.rtl  // Use ui.TextDirection.rtl for Arabic
            : ui.TextDirection.ltr,  // Use ui.TextDirection.ltr for other languages
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLeaveTypeDropdown(),
              const SizedBox(height: 20),
              _buildRemainingDays(),
              const SizedBox(height: 20),
              _buildDateField(true),
              const SizedBox(height: 20),
              _buildDateField(false),
              const SizedBox(height: 20),
              _buildNotesField(),
              const SizedBox(height: 30),
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
