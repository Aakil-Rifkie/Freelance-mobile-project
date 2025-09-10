import 'package:flutter/material.dart';

class CustomLoader {
  // Show the custom loader as a popup (modal) with default values
  static void show(BuildContext context,
      {String title = "Please wait", String description = "Please wait..."}) {
    showDialog(
      context: context,
      barrierDismissible: false, // Prevent dismissing by tapping outside
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                // Description
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                // Loader (Spinner)
                const CircularProgressIndicator(),
              ],
            ),
          ),
        );
      },
    );
  }

  // Hide the custom loader
  static void hide(BuildContext context) {
    Navigator.pop(context); // Close the dialog
  }
}