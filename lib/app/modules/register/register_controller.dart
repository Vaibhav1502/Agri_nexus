// import 'dart:convert';
// import 'package:agri_nexus_ht/app/data/providers/dealer_provider.dart';
// import 'package:agri_nexus_ht/app/modules/profile/profile_controller.dart';
// import 'package:agri_nexus_ht/app/services/avigation_service.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import '../../services/storage_service.dart';
// import '../../routes/app_pages.dart';

// import 'package:agri_nexus_ht/api_config.dart';

// class RegisterController extends GetxController {
//   var isLoading = false.obs;
//   final storageService = StorageService();

//    // Reuse the DealerProvider to handle the business submission
//   final dealerProvider = DealerProvider();
//   // We need ProfileController to refresh state after registration
//   final profileController = Get.put(ProfileController()); 

//   var isPasswordHidden = true.obs;

//   // --- FORM CONTROLLERS ---
//   final nameController = TextEditingController();
//   final emailController = TextEditingController();
//   final phoneController = TextEditingController();
//   final passwordController = TextEditingController();
  
//   // Dealer Specific Controllers
//   final businessNameController = TextEditingController();
//   final gstController = TextEditingController();
//   final addressController = TextEditingController();
//   final websiteController = TextEditingController();
//   final descriptionController = TextEditingController();
//   var termsAccepted = false.obs;

//   void togglePasswordVisibility() {
//     isPasswordHidden.value = !isPasswordHidden.value;
//   }

//   Future<void> registerUser({
    
//     required String role,
//   }) async {
//      if (phoneController.text.length != 10) {
//       Get.snackbar("Error", "Phone number must be 10 digits.");
//       // We might want to stop the loading indicator if validation fails early.
//       isLoading.value = false;
//       return;
//     }

//      // 2. DEALER SPECIFIC VALIDATION
//     if (role == 'dealer') {
      
//        if (!termsAccepted.value) {
//         Get.snackbar("Error", "Please accept the terms and conditions.");
//         return;
//       }
//       // Add specific GST/Empty checks here if not handled by UI form key
//     }
//     isLoading.value = true;

//     final url = Uri.parse('$baseUrl/register');
//     final registerBody = {
//       "name": nameController.text.trim(),
//       "email": emailController.text.trim(),
//       "password": passwordController.text.trim(),
//       "password_confirmation": passwordController.text.trim(),
//       "role": role,
//       "phone": phoneController.text.trim(),
//     };

//     try {
//       final response = await http.post(
//         url,
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode(registerBody),
//       );

//       final data = jsonDecode(response.body);

//       if ((response.statusCode == 200 || response.statusCode == 201) && data["success"] == true) {
//         final token = data["data"]["token"];
//         await storageService.saveToken(token);
//         print("✅ User Registered. Token saved.");

//          if (role == 'dealer') {
//           print("🚀 Step 2: Submitting Dealer Business Details...");

//            if (role == 'dealer') {
//           print("🚀 Step 2: Submitting Dealer Business Details...");
          
//           // 👇 --- FIXED LOGIC IS HERE --- 👇
          
//           String gstVal = gstController.text.trim();
//           if (gstVal.isEmpty) {
//             gstVal = ""; 
//           }

//            String? webVal = websiteController.text.trim();
//           if (webVal.isEmpty) webVal = null; // Send null if empty
          
//           String? descVal = descriptionController.text.trim();
//           if (descVal.isEmpty) descVal = null; // Send null if empty
           
          
//           final dealerDetails = {
//             // User info again (required by your specific endpoint)
//             "name": nameController.text.trim(),
//             "email": emailController.text.trim(),
//             "phone": phoneController.text.trim(),
            
//             // Business info
//             "business_name": businessNameController.text.trim(),
//              "gst_number": gstVal,
//             //"gst_number": gstController.text.trim(),
//             "business_address": addressController.text.trim(),
//             "company_website": webVal,
//             "business_description": descVal,
//             // "company_website": websiteController.text.trim(),
//             // "business_description": descriptionController.text.trim(),
//             "terms_accepted": true,
//           };

//           // 👇 --- ADD THIS LOG --- 👇
//   print("--- 📤 DEALER PAYLOAD ---");
//   print(jsonEncode(dealerDetails));
//   print("-----------------------");
//   // 👆 -------------------- 👆

//           // Use the existing provider logic which handles the token header
//           await dealerProvider.submitDealerRegistration(dealerDetails);
//           print("✅ Dealer Details Submitted.");
//         }}

//         Get.snackbar("Success", "Registration Successful!");

//          // Refresh profile to get the full state (including business_name)
//         await profileController.fetchAndUpdateUserProfile();
//         // 👇 Navigate to login screen
//          NavigationService().redirectUser();
//         // await Future.delayed(const Duration(seconds: 2)); // Give user time to see snackbar
//         // Get.offNamed(AppRoutes.login);
//       } else {
//          // 👇 --- 2. THIS IS HOW YOU SHOW THE SPECIFIC MESSAGE --- 👇
//         String errorMessage = data["message"] ?? "Registration failed";
        
//         // If the backend sends detailed errors (like "email already taken")
//         if (data['errors'] != null) {
//           if (data['errors'] is Map) {
//              final Map errors = data['errors'];
//              if (errors.isNotEmpty) {
//                // Get the first error message from the list
//                errorMessage = errors.values.first[0];
//              }
//           }
//         }
//         // 👆 --------------------------------------------------- 👆
        
//         Get.snackbar("Error", errorMessage);
//         //Get.snackbar("Error", data["message"] ?? "Registration failed");
//       }
//     } catch (e) {
//       Get.snackbar("Error", "Something went wrong: $e");
//     } finally {
//       isLoading.value = false;
//     }

    
//   }
// }


import 'dart:convert';
import 'package:agri_nexus_ht/app/data/providers/dealer_provider.dart';
import 'package:agri_nexus_ht/app/modules/profile/profile_controller.dart';
import 'package:agri_nexus_ht/app/services/avigation_service.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../services/storage_service.dart';
import '../../routes/app_pages.dart';
import 'package:agri_nexus_ht/api_config.dart';

class RegisterController extends GetxController {
  var isLoading = false.obs;
  final storageService = StorageService();
  final dealerProvider = DealerProvider();
  final profileController = Get.put(ProfileController()); 

  var isPasswordHidden = true.obs;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  
  final businessNameController = TextEditingController();
  final gstController = TextEditingController();
  final addressController = TextEditingController();
  final websiteController = TextEditingController();
  final descriptionController = TextEditingController();
  var termsAccepted = false.obs;

  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  Future<void> registerUser({required String role}) async {
     if (phoneController.text.length != 10) {
      Get.snackbar("Error", "Phone number must be 10 digits.");
      isLoading.value = false;
      return;
    }

    if (role == 'dealer') {
       if (!termsAccepted.value) {
        Get.snackbar("Error", "Please accept the terms and conditions.");
        return;
      }
    }
    
    isLoading.value = true;

    final url = Uri.parse('$baseUrl/register');
    final registerBody = {
      "name": nameController.text.trim(),
      "email": emailController.text.trim(),
      "password": passwordController.text.trim(),
      "password_confirmation": passwordController.text.trim(),
      "role": role,
      "phone": phoneController.text.trim(),
    };

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(registerBody),
      );

      final data = jsonDecode(response.body);

      if ((response.statusCode == 200 || response.statusCode == 201) && data["success"] == true) {
        final token = data["data"]["token"];
        await storageService.saveToken(token);
        print("✅ User Registered. Token saved.");

         if (role == 'dealer') {
          print("🚀 Step 2: Submitting Dealer Business Details...");
          
          // 👇 --- 1. LOGIC FOR OPTIONAL FIELDS --- 👇
          String gstVal = gstController.text.trim();
          if (gstVal.isEmpty) gstVal = ""; // Send "N/A" if empty

          String? webVal = websiteController.text.trim();
          if (webVal.isEmpty) webVal = "null"; // Send null if empty
          
          String? descVal = descriptionController.text.trim();
          if (descVal.isEmpty) descVal = "null"; // Send null if empty
          // 👆 ---------------------------------- 👆

          final dealerDetails = {
            "name": nameController.text.trim(),
            "email": emailController.text.trim(),
            "phone": phoneController.text.trim(),
            "business_name": businessNameController.text.trim(),
            "business_address": addressController.text.trim(),
            
            // Use the processed variables
            "gst_number": gstVal, 
            "company_website": webVal,
            "business_description": descVal,
            
            "terms_accepted": true,
          };

          print("--- 📤 DEALER PAYLOAD ---");
          print(jsonEncode(dealerDetails));
          print("-----------------------");

          await dealerProvider.submitDealerRegistration(dealerDetails);
          print("✅ Dealer Details Submitted.");
        }

        Get.snackbar("Success", "Registration Successful!");
        await profileController.fetchAndUpdateUserProfile();
        NavigationService().redirectUser();
        
      } else {
        // 👇 --- 2. THIS IS HOW YOU SHOW THE SPECIFIC MESSAGE --- 👇
        String errorMessage = data["message"] ?? "Registration failed";
        
        // If the backend sends detailed errors (like "email already taken")
        if (data['errors'] != null) {
          if (data['errors'] is Map) {
             final Map errors = data['errors'];
             if (errors.isNotEmpty) {
               // Get the first error message from the list
               errorMessage = errors.values.first[0];
             }
          }
        }
        // 👆 --------------------------------------------------- 👆
        
        Get.snackbar("Error", errorMessage);
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
