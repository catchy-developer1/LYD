import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';

void showCustomToast(
    BuildContext context,
    String message, {
      Color? backgroundColor,
      Color? textColor,
      Duration duration = const Duration(seconds: 2),
    }) {
  final overlay = Overlay.of(context);
  final overlayEntry = OverlayEntry(
    builder: (context) => Positioned(
      top: 50,
      left: 20,
      right: 20,
      child: Material(
        color: Colors.transparent,
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: backgroundColor ?? AppColors.primary, // default if null
              borderRadius: BorderRadius.circular(30),
            ),
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.8,
            ),
            child: Text(
              message,
              softWrap: true,
              style: TextStyle(
                color: textColor ?? Colors.white, // default if null
                fontSize: MediaQuery.of(context).size.width * 0.034,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    ),
  );

  overlay.insert(overlayEntry);

  Future.delayed(duration, () {
    overlayEntry.remove();
  });
}
