import 'package:flutter/material.dart';

class ErrorHandler {
  static void show(BuildContext context, Object error) {
    debugPrint(error.toString());

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Something went wrong. Please try again.")),
    );
  }
}
