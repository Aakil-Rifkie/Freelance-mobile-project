import 'package:flutter/material.dart';
import 'package:employee_self_service/services/d365_service.dart';
import 'package:intl/intl.dart';
import '../models/payslip.dart';
import '../models/translation.dart';  // Import translation file

class PayslipScreen extends StatefulWidget {
  const PayslipScreen({super.key});

  @override
  _PayslipScreenState createState() => _PayslipScreenState();
}

class _PayslipScreenState extends State<PayslipScreen> {
  String? _selectedYear;
  String? _selectedMonth;
  late List<String> _years;
  late Map<String, int> _monthMap;
  bool _isLoading = false;
  List<Payslip> _payslipData = [];
  double _totalAmount = 0.0;

  final D365Service _d365Service = D365Service();

  @override
  void initState() {
    super.initState();
    _initializeDateLists();
  }

  void _initializeDateLists() {
    final int currentYear = DateTime.now().year;
    _years = List<String>.generate(6, (index) => (currentYear - 2 + index).toString());

    // Get localized months from the translation file
    List<String> months = Translation.getMonths();  // This will get the correct months based on the current language

    _monthMap = {
      for (int i = 0; i < months.length; i++) months[i]: i + 1,
    };
  }

  Future<void> _fetchPayslipData(int year, int month) async {
    setState(() {
      _isLoading = true;
      _totalAmount = 0.0;
    });

    try {
      final payslipData = await _d365Service.getPayslipInformation(year, month);

      // Calculate total amount
      double total = payslipData.fold(0.0, (sum, item) {
        double amount = double.tryParse(item.amount) ?? 0.0;
        return sum + (item.sign == '-' ? -amount : amount);
      });

      setState(() {
        _payslipData = payslipData;
        _totalAmount = total;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to fetch payslip data: $e')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _showSelectMonthDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(Translation.getText('selectYearMonth')),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                value: _selectedYear,
                decoration: InputDecoration(
                  labelText: Translation.getText('year'),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                items: _years.map((year) => DropdownMenuItem(value: year, child: Text(year))).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedYear = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedMonth,
                decoration: InputDecoration(
                  labelText: Translation.getText('month'),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                items: _monthMap.keys.map((month) => DropdownMenuItem(value: month, child: Text(month))).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedMonth = value;
                  });
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(Translation.getText('cancel')),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                if (_selectedYear != null && _selectedMonth != null) {
                  _fetchPayslipData(
                    int.parse(_selectedYear!),
                    _monthMap[_selectedMonth!]!,
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(Translation.getText('pleaseSelectYearMonth'))),
                  );
                }
              },
              child: Text(Translation.getText('ok')),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPayslipList() {
    if (_payslipData.isEmpty) {
      return Center(
        child: Text(
          Translation.getText('nothingFound'),
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return ListView(
      children: [
        ..._payslipData.map((payslip) {
          return Card(
            elevation: 4,
            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    payslip.description,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    payslip.amount,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    payslip.description,
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
          );
        }),
        Card(
          elevation: 4,
          margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _totalAmount.toStringAsFixed(2),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(Translation.getText('payslip'))),
      body: Column(
        children: [
          Expanded(
            child: _isLoading
                ? Center(child: CircularProgressIndicator())
                : _buildPayslipList(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showSelectMonthDialog,
        label: Text(
          _selectedYear != null && _selectedMonth != null
              ? '$_selectedYear $_selectedMonth'
              : Translation.getText('selectMonth'),
        ),
        icon: Icon(Icons.calendar_today),
        backgroundColor: Colors.blueGrey,
      ),
    );
  }
}
