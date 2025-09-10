import 'package:flutter/material.dart';
import 'package:employee_self_service/models/translation.dart';
import 'package:employee_self_service/screens/wrapper_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Define language options with their codes
  static const Map<String, String> languageOptions = {
    'en': 'English',
    'ar': 'عربي',
  };

  late String _selectedLanguage;

  @override
  void initState() {
    super.initState();
    _selectedLanguage = Translation.currentLanguage ?? 'en';
  }

  Future<void> _saveLanguage() async {
    try {
      await Translation.changeLanguage(_selectedLanguage);

      if (!mounted) return;

      // Get the NavigatorState
      final navigator = Navigator.of(context);

      // Show success message in the new language
      final String successMessage = _selectedLanguage == 'ar'
          ? 'تم حفظ اللغة بنجاح'
          : 'Language saved successfully';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(successMessage),
          behavior: SnackBarBehavior.floating,
        ),
      );

      // Pop until we reach the root
      while (navigator.canPop()) {
        navigator.pop();
      }

      // Force rebuild the entire app by pushing a new instance of your root widget
      navigator.pushReplacement(
        MaterialPageRoute(
          builder: (context) => const WrapperScreen(), // Your app's root screen
        ),
      );

    } catch (e) {
      if (!mounted) return;

      final String errorMessage = _selectedLanguage == 'ar'
          ? 'فشل في حفظ اللغة'
          : 'Failed to save language';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = _selectedLanguage == 'ar';

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(isArabic ? 'إعدادات' : 'Settings'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedLanguage,
                      isExpanded: true,
                      icon: const Icon(Icons.arrow_drop_down),
                      items: languageOptions.entries.map((entry) {
                        return DropdownMenuItem<String>(
                          value: entry.key,
                          child: Text(entry.value),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() {
                            _selectedLanguage = newValue;
                          });
                        }
                      },
                    ),
                  ),
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: _saveLanguage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF32415e),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  isArabic ? 'حفظ' : 'Save',
                  style: const TextStyle(
                      fontSize: 16,
                      color: Color(0xFFf5ffff),

                  ),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  isArabic ? 'إلغاء' : 'Cancel',
                  style: const TextStyle(
                      fontSize: 16,
                      color: Color(0xFFf5ffff),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}