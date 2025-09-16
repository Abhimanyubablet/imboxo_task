
import 'package:flutter/material.dart';

import 'consts/colors/colors.dart';


class Utils {

  static void showCustomToastTop(BuildContext context, String message) {
    final screenHeight = MediaQuery.of(context).size.height;
    OverlayEntry overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        bottom: screenHeight * 0.824,
        left: 10,
        right: 10,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: customTextFieldButtonColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                message,
                style: const TextStyle(color: Colors.white, fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );

    // Insert toast into the overlay
    Overlay.of(context).insert(overlayEntry);

    // Remove after 2 seconds
    Future.delayed(const Duration(seconds: 2)).then((value) {
      overlayEntry.remove();
    });
  }


  static void showCustomToastLogin(BuildContext context, String message, {required bool isError}) {
    final screenHeight = MediaQuery.of(context).size.height;
    OverlayEntry overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        bottom: screenHeight * 0.88,
        left: 10,
        right: 10,
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isError ? Colors.red : Colors.green, // Red for error, green for success
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    isError ? Icons.error_outline : Icons.check_circle,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    message,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    // Insert toast into the overlay
    Overlay.of(context).insert(overlayEntry);

    // Remove after 2 seconds
    Future.delayed(const Duration(seconds: 2)).then((value) {
      overlayEntry.remove();
    });
  }

  static void snackBar(BuildContext context, String title, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "$title\n$message",
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.teal,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

}
