import 'package:employee_self_service/screens/home_screen.dart';
import 'package:employee_self_service/screens/wrapper_screen.dart';
import 'package:employee_self_service/models/translation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');

  // Initialize SharedPreferences and load saved language
  await Translation.init();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Future<void>? _languageInitialization;

  @override
  void initState() {
    super.initState();
    _languageInitialization = _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    await Translation.init();  // Initialize language from SharedPreferences
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _languageInitialization,
      builder: (context, snapshot) {
        // If language initialization is not done, show a loading indicator
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const MaterialApp(
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter API Example',
          theme: ThemeData(primarySwatch: Colors.blue),
          home: const WrapperScreen(),
          builder: (context, child) {
            return Directionality(
              textDirection: Translation.currentLanguage == 'ar'
                  ? TextDirection.rtl
                  : TextDirection.ltr,
              child: child!,
            );
          },
        );
      },
    );
  }
}
