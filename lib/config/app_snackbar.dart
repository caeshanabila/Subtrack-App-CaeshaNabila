import 'package:flutter/material.dart';

class AppSnackbar {
  static void show(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,

        backgroundColor: Colors.white,

        elevation: 8,

        margin: const EdgeInsets.all(20),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),

        content: Text(
          message,

          style: const TextStyle(
            color: Color(0xFF183B56),

            fontWeight: FontWeight.w600,

            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
