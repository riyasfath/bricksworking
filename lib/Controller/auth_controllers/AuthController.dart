// import 'package:bricksnmix/Controller/CartController.dart';
// import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
// import 'package:bricksnmix/Screens/Home.dart';
// import 'package:bricksnmix/Screens/auth/otp_login/Name_Screen.dart';
// import 'package:bricksnmix/Screens/auth/user_login/OTP_verify.dart';

// import 'package:bricksnmix/generated/appColors.dart';
// import 'package:bricksnmix/services/user_services.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class AuthController extends GetxController {
//   RxBool isEmailLoading = false.obs;
//   RxBool isOtpLoading = false.obs;
//   RxBool isNameLoading = false.obs;

//   Future<void> postEmailLogin(pEmailId, BuildContext context) async {
//     try {
//       isEmailLoading(true);
//       String? errorMessage = await UserService.requestEmailLogin(pEmailId);

//       if (errorMessage == null) {
//         if (context.mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               content: Text("Otp has sent to your email id"),
//             ),
//           );
//         }
//         Get.to(() => UpiNumberInputScreen(
//               enteredEmailId: pEmailId,
//             ));
//         // Get.to(() => SemiOTP(
//         //       enteredEmailId: pEmailId,
//         //     ));
//         // Get.to(() => AnimatedSemiOTP(
//         //       enteredEmailId: pEmailId,
//         //     ));
//       } else {
//         Get.snackbar(
//           'Error',
//           errorMessage,
//           backgroundColor: Appcolors.red,
//           colorText: Appcolors.white,
//         );
//       }
//     } catch (e) {
//       Get.snackbar(
//         'Error',
//         'email validation failed',
//         backgroundColor: Appcolors.red,
//         colorText: Appcolors.white,
//       );
//     } finally {
//       isEmailLoading(false);
//     }
//   }

//   Future<void> sendOtpForLogin(
//     String pEmailId,
//     String pOtp,
//     BuildContext context,
//   ) async {
//     final AccessController accessController = Get.find<AccessController>();
//     final CartController cartController = Get.find<CartController>();
//     try {
//       isOtpLoading(true);
//       String? response = await UserService.sendOtpForLogin(
//         pEmailId,
//         pOtp,
//         accessController,
//         cartController,
//       );

//       if (response == null) {
//         if (context.mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               content: Text("OTP verified successfully"),
//             ),
//           );
//         }
//         Get.to(() => NameScreen(enteredEmailId: pEmailId));
//       } else if (!response.startsWith("Error:")) {
//         if (context.mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               content: Text("OTP verified successfully"),
//             ),
//           );
//         }
//         Get.offAll(() => const HomeScreen());
//       } else {
//         if (context.mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(response),
//               backgroundColor: Colors.red,
//             ),
//           );
//         }
//       }
//     } catch (e) {
//       Get.snackbar(
//         'Error',
//         'OTP validation Failed',
//         backgroundColor: Appcolors.red,
//         colorText: Appcolors.white,
//       );
//     } finally {
//       isOtpLoading(false);
//     }
//   }

//   Future<void> addNameForLogin(
//     emailId,
//     firstName,
//     BuildContext context,
//   ) async {
//     final AccessController accessController = Get.find<AccessController>();
//     try {
//       isNameLoading(true);
//       String? errorMessage = await UserService.addNameForLogin(
//         emailId,
//         firstName,
//         accessController,
//       );

//       if (errorMessage == null) {
//         if (context.mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               content: Text("Name Added Successfully"),
//             ),
//           );
//         }
//         Get.offAll(() => const HomeScreen());
//       } else {
//         Get.snackbar(
//           'Error',
//           errorMessage,
//           backgroundColor: Appcolors.red,
//           colorText: Appcolors.white,
//         );
//       }
//     } catch (e) {
//       Get.snackbar(
//         'Error',
//         'Name added failed',
//         backgroundColor: Appcolors.red,
//         colorText: Appcolors.white,
//       );
//     } finally {
//       isNameLoading(false);
//     }
//   }
// }
import 'package:bricksnmix/Controller/CartController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/Screens/auth/otp_login/Name_Screen.dart';
import 'package:bricksnmix/Screens/auth/user_login/OTP_verify.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/services/user_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  RxBool isEmailLoading = false.obs;
  RxBool isOtpLoading = false.obs;
  RxBool isNameLoading = false.obs;

  // Store the identifier and type for OTP verification
  RxString currentIdentifier = ''.obs;
  RxString currentIdentifierType = ''.obs; // 'email' or 'mobile'

  /// Request OTP for Email or Phone
  /// Automatically detects if input is email or phone number
  Future<void> requestOtpLogin(String identifier, BuildContext context) async {
    try {
      isEmailLoading(true);

      // Determine if identifier is email or phone
      String type = _detectIdentifierType(identifier);
      String formattedIdentifier = identifier.trim();

      // If it's a phone number, ensure it has country code
      if (type == 'mobile') {
        formattedIdentifier = _formatPhoneNumber(formattedIdentifier);
      }

      // Store for later use in OTP verification
      currentIdentifier.value = formattedIdentifier;
      currentIdentifierType.value = type;

      String? errorMessage = await UserService.requestOtpLogin(
        identifier: formattedIdentifier,
        type: type,
      );

      if (errorMessage == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                type == 'email'
                    ? "OTP has been sent to your email"
                    : "OTP has been sent to your phone number",
              ),
            ),
          );
        }
        Get.to(() => UpiNumberInputScreen(
              enteredEmailId: formattedIdentifier,
            ));
      } else {
        Get.snackbar(
          'Error',
          errorMessage,
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to send OTP',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      isEmailLoading(false);
    }
  }

  /// Verify OTP for Email or Phone - ALWAYS GO TO HOME SCREEN
  Future<void> verifyOtpLogin(
    String identifier,
    String otp,
    BuildContext context,
  ) async {
    final AccessController accessController = Get.find<AccessController>();
    final CartController cartController = Get.find<CartController>();

    try {
      isOtpLoading(true);

      // Determine type from identifier
      String type = _detectIdentifierType(identifier);
      String formattedIdentifier = identifier.trim();

      // If it's a phone number, ensure it has country code
      if (type == 'mobile') {
        formattedIdentifier = _formatPhoneNumber(formattedIdentifier);
      }

      String? response = await UserService.verifyOtpLogin(
        identifier: formattedIdentifier,
        type: type,
        otp: otp,
        accessController: accessController,
        cartController: cartController,
      );

      // Check if it's an error response
      if (response != null && response.startsWith("Error:")) {
        // Show error message
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(response.replaceFirst("Error: ", "")),
              backgroundColor: Colors.red,
            ),
          );
        }
      } else {
        // Success - ALWAYS go to home screen (skip name screen)
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Login successful!"),
              backgroundColor: Colors.green,
            ),
          );
        }
        Get.offAll(() => const HomeScreen());
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'OTP validation failed',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      isOtpLoading(false);
    }
  }

  // ==================== BACKWARD COMPATIBILITY METHODS ====================

  /// Old method - kept for backward compatibility
  /// Now uses the new unified API internally
  Future<void> postEmailLogin(String pEmailId, BuildContext context) async {
    await requestOtpLogin(pEmailId, context);
  }

  /// Old method - kept for backward compatibility
  /// Now uses the new unified API internally
  Future<void> sendOtpForLogin(
    String pEmailId,
    String pOtp,
    BuildContext context,
  ) async {
    await verifyOtpLogin(pEmailId, pOtp, context);
  }

  // ==================== HELPER METHODS ====================

  /// Detect if identifier is email or phone number
  String _detectIdentifierType(String identifier) {
    // Remove all whitespace
    String cleaned = identifier.trim().replaceAll(' ', '');

    // Check if it's an email (contains @ and .)
    if (cleaned.contains('@') && cleaned.contains('.')) {
      return 'email';
    }

    // Check if it's a phone number (contains only digits, +, -, (, ))
    final phoneRegex = RegExp(r'^[\d\s\-\+\(\)]+$');
    if (phoneRegex.hasMatch(cleaned)) {
      return 'mobile';
    }

    // Default to email if unsure
    return 'email';
  }

  /// Format phone number with country code
  String _formatPhoneNumber(String phone) {
    // Remove all non-digit characters except +
    String cleaned = phone.replaceAll(RegExp(r'[^\d\+]'), '');

    // If it doesn't start with +, add +91 (India code)
    if (!cleaned.startsWith('+')) {
      cleaned = '+91$cleaned';
    }

    return cleaned;
  }

  /// Validate email format
  bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email.trim());
  }

  /// Validate phone number format
  bool isValidPhone(String phone) {
    // Remove all non-digit characters except +
    String cleaned = phone.replaceAll(RegExp(r'[^\d\+]'), '');

    // Check if it has at least 10 digits
    final digitsOnly = cleaned.replaceAll('+', '');
    return digitsOnly.length >= 10 && digitsOnly.length <= 15;
  }

  /// Validate identifier (email or phone)
  String? validateIdentifier(String value) {
    if (value.isEmpty) {
      return 'Please enter your email or phone number';
    }

    String type = _detectIdentifierType(value);

    if (type == 'email') {
      if (!isValidEmail(value)) {
        return 'Please enter a valid email';
      }
    } else if (type == 'mobile') {
      if (!isValidPhone(value)) {
        return 'Please enter a valid phone number';
      }
    }

    return null;
  }

  // ==================== NAME SCREEN ====================
  // This is kept for users who manually navigate to name screen

  Future<void> addNameForLogin(
    emailId,
    firstName,
    BuildContext context,
  ) async {
    final AccessController accessController = Get.find<AccessController>();
    try {
      isNameLoading(true);
      String? errorMessage = await UserService.addNameForLogin(
        emailId,
        firstName,
        accessController,
      );

      if (errorMessage == null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Name Added Successfully"),
            ),
          );
        }
        Get.offAll(() => const HomeScreen());
      } else {
        Get.snackbar(
          'Error',
          errorMessage,
          backgroundColor: Appcolors.red,
          colorText: Appcolors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Name added failed',
        backgroundColor: Appcolors.red,
        colorText: Appcolors.white,
      );
    } finally {
      isNameLoading(false);
    }
  }
}
