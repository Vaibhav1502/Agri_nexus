import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:toastification/toastification.dart';

class CustomToast {
  
  // ✅ SUCCESS TOAST
  static void showSuccess(String title, String message) {
    toastification.show(
      context: Get.context!, // We use Get.context so you don't have to pass it manually
      type: ToastificationType.success,
      style: ToastificationStyle.minimal, // Options: flat, fillColored, minimal, simple
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      description: Text(message),
      alignment: Alignment.topRight, // Shows at the bottom (Client usually prefers this)
      autoCloseDuration: const Duration(seconds: 3),
      borderRadius: BorderRadius.circular(12.0),
      boxShadow: const [
        BoxShadow(
          color: Color(0x07000000),
          blurRadius: 16,
          offset: Offset(0, 16),
          spreadRadius: 0,
        )
      ],
      showProgressBar: true,
      dragToClose: true,
    );
  }

  // ❌ ERROR TOAST
  static void showError(String title, String message) {
    toastification.show(
      context: Get.context!,
      type: ToastificationType.error,
      style: ToastificationStyle.minimal,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      description: Text(message),
      alignment: Alignment.bottomRight,
      autoCloseDuration: const Duration(seconds: 3),
      borderRadius: BorderRadius.circular(12.0),
      showProgressBar: true,
      dragToClose: true,
    );
  }

  // ⚠️ WARNING TOAST
  static void showWarning(String title, String message) {
    toastification.show(
      context: Get.context!,
      type: ToastificationType.warning,
      style: ToastificationStyle.flat,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      description: Text(message),
      alignment: Alignment.bottomCenter,
      autoCloseDuration: const Duration(seconds: 3),
      borderRadius: BorderRadius.circular(12.0),
      showProgressBar: false,
    );
  }
}