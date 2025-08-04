import 'package:blood_donation_system/core/utils/color_utils.dart';
import 'package:flutter/material.dart';

class DialogBox {
  /// Shows a confirmation dialog with customizable title, message, and callbacks.
  static void showConfirmBox({
    required BuildContext context,
    required String title,
    required String message,
    required VoidCallback onCancelPressed,
    required VoidCallback onOkPressed,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false, // Prevents dialog from closing on outside tap
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          message,
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop(); // Dismiss dialog
              onCancelPressed();
            },
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: whiteColor,
            ),
            onPressed: () {
              Navigator.of(ctx).pop(); // Dismiss dialog
              onOkPressed();
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
}
