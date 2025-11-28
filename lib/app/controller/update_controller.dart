// import 'dart:convert';
// import 'package:get/get.dart';
// import 'package:package_info_plus/package_info_plus.dart';
// import 'package:http/http.dart' as http;
// import 'package:ota_update/ota_update.dart';
// import 'package:flutter/material.dart';

// class UpdateController extends GetxController {
  
//   @override
//   void onReady() {
//     super.onReady();
//     checkForUpdate(); 
//   }

//   Future<void> checkForUpdate() async {
//     try {
//       // 1. Get Current App Version
//       PackageInfo packageInfo = await PackageInfo.fromPlatform();
//       String currentVersion = packageInfo.version; 

//       // 2. Check Server Version
//       // 👇 YOUR EXACT URL HERE
//       final response = await http.get(Uri.parse("https://staging.greenekart.in/app-updates/version.json"));

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         String serverVersion = data['version'];
//         String apkUrl = data['url'];
//         String message = data['message'];
//         bool forceUpdate = data['force_update'] ?? false;

//         // 3. Compare
//         if (_isVersionGreaterThan(serverVersion, currentVersion)) {
//           _showUpdateDialog(apkUrl, message, forceUpdate);
//         }
//       }
//     } catch (e) {
//       print("Update check failed: $e");
//     }
//   }

//   // Version Comparison Logic (e.g., "1.0.1" > "1.0.0")
//   bool _isVersionGreaterThan(String newVersion, String currentVersion) {
//     List<int> v1 = newVersion.split('.').map(int.parse).toList();
//     List<int> v2 = currentVersion.split('.').map(int.parse).toList();
//     for (int i = 0; i < 3; i++) {
//       if (v1[i] > v2[i]) return true;
//       if (v1[i] < v2[i]) return false;
//     }
//     return false;
//   }

//   void _showUpdateDialog(String url, String message, bool forceUpdate) {
//     Get.defaultDialog(
//       title: "Update Available 🚀",
//       content: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Text(message, textAlign: TextAlign.center),
//       ),
//       barrierDismissible: !forceUpdate, // If forced, user CANNOT close dialog
//       confirm: ElevatedButton(
//         onPressed: () {
//           Get.back();
//           _downloadAndInstall(url);
//         },
//         style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
//         child: const Text("Update Now", style: TextStyle(color: Colors.white)),
//       ),
//       cancel: forceUpdate ? null : TextButton( // Hide cancel if forced
//         onPressed: () => Get.back(),
//         child: const Text("Later"),
//       ),
//     );
//   }

//   void _downloadAndInstall(String url) {
//     try {
//       OtaUpdate().execute(url, destinationFilename: 'green_leaf_update.apk').listen(
//         (OtaEvent event) {
//           // You can show a progress bar here if you want
//           print('DOWNLOADING: ${event.status} : ${event.value}%');
//         },
//       );
//     } catch (e) {
//       Get.snackbar("Error", "Update failed to download.");
//     }
//   }
// }