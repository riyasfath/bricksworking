// import 'package:bricksnmix/Controller/auth_controllers/AuthController.dart';
// import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
// import 'package:bricksnmix/generated/appColors.dart';
// import 'package:bricksnmix/generated/assets.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:pin_code_fields/pin_code_fields.dart';

// class UpiNumberInputScreen extends StatefulWidget {
//   final String enteredEmailId;
//   const UpiNumberInputScreen({super.key, required this.enteredEmailId});

//   @override
//   State<UpiNumberInputScreen> createState() => _UpiNumberInputScreenState();
// }

// class _UpiNumberInputScreenState extends State<UpiNumberInputScreen> {
//   final AuthController authController = Get.put(AuthController());
//   final TextEditingController otpController = TextEditingController();
//   final _formKey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Appcolors.darkSpringGreen,
//       body: Container(
//         height: double.infinity,
//         margin: const EdgeInsets.only(
//           top: 40,
//           left: 15,
//           right: 15,
//           bottom: 30,
//         ),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(
//             color: Appcolors.pureWhite,
//             width: 2.0,
//           ),
//         ),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               Align(
//                 alignment: Alignment.bottomLeft,
//                 child: Padding(
//                   padding: const EdgeInsets.only(left: 8.0),
//                   child: IconButton(
//                     icon: const Icon(
//                       Icons.arrow_back,
//                       color: Appcolors.pureWhite,
//                     ),
//                     onPressed: () {
//                       Get.back();
//                     },
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 180),
//               Padding(
//                 padding: const EdgeInsets.only(
//                   left: 15,
//                   right: 15,
//                 ),
//                 child: Form(
//                   key: _formKey,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Container(
//                         height: 40,
//                         padding: const EdgeInsets.all(4),
//                         decoration: BoxDecoration(
//                           color: Appcolors.yellowOrange,
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             SizedBox(
//                               width: 150,
//                               child: ElevatedButton(
//                                 onPressed: () {},
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Appcolors.pureWhite,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                 ),
//                                 child: const Text(
//                                   'Login with OTP',
//                                   style: TextStyle(
//                                     color: Appcolors.black,
//                                     fontSize: 12,
//                                     fontWeight: FontWeight.w900,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             InkWell(
//                               onTap: () {
//                                 Get.to(() => const Login());
//                               },
//                               child: const Text(
//                                 'Login with Password',
//                                 style: TextStyle(
//                                   color: Appcolors.black,
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.w900,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(height: 15),
//                       const Center(
//                         child: Text(
//                           "Enter OTP received on your Email ID",
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w400,
//                             color: Appcolors.pureWhite,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 15),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const Icon(
//                             Icons.email,
//                             color: Appcolors.yellowOrange,
//                             size: 24,
//                           ),
//                           const SizedBox(width: 8),
//                           Text(
//                             widget.enteredEmailId,
//                             style: const TextStyle(
//                               color: Appcolors.white,
//                               fontSize: 12,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           )
//                         ],
//                       ),
//                       const SizedBox(height: 15),

//                       // OTP Input Fields
//                       PinCodeTextField(
//                         appContext: context,
//                         length: 6,
//                         controller: otpController,
//                         keyboardType: TextInputType.number,
//                         animationType: AnimationType.fade,
//                         pinTheme: PinTheme(
//                           shape: PinCodeFieldShape.box,
//                           borderRadius: BorderRadius.circular(8),
//                           fieldHeight: 48,
//                           fieldWidth: 50,
//                           activeFillColor: Appcolors.pureWhite,
//                           inactiveFillColor: Appcolors.pureWhite,
//                           selectedFillColor: Appcolors.pureWhite,
//                           activeColor: Appcolors.yellowOrange,
//                           inactiveColor: Colors.grey,
//                           selectedColor: Appcolors.yellowOrange,
//                         ),
//                         animationDuration: const Duration(milliseconds: 300),
//                         enableActiveFill: true,
//                         onCompleted: (value) {},
//                         onChanged: (value) {},
//                       ),
//                       const SizedBox(height: 15),
//                       const Center(
//                         child: Text(
//                           'Didn’t get the OTP?',
//                           style: TextStyle(
//                             color: Appcolors.white,
//                             fontSize: 12,
//                             fontWeight: FontWeight.normal,
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 25),
//                       Center(
//                         child: InkWell(
//                           onTap: () {
//                             authController.postEmailLogin(
//                               widget.enteredEmailId,
//                               context,
//                             );
//                           },
//                           child: const Text(
//                             'Resend OTP via email',
//                             style: TextStyle(
//                               color: Appcolors.white,
//                               fontSize: 13,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 30),
//                       SizedBox(
//                         width: double.infinity,
//                         height: 40,
//                         child: Obx(
//                           () => ElevatedButton(
//                             onPressed: () async {
//                               if (_formKey.currentState!.validate() &&
//                                   otpController.text.length == 6) {
//                                 String otp = otpController.text;
//                                 authController.sendOtpForLogin(
//                                   widget.enteredEmailId,
//                                   otp,
//                                   context,
//                                 );
//                               } else {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   const SnackBar(content: Text("Invalid OTP")),
//                                 );
//                               }
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Appcolors.yellowOrange,
//                               foregroundColor: Appcolors.white,
//                               minimumSize: const Size(100, 30),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                             ),
//                             child: authController.isOtpLoading.isTrue
//                                 ? const CircularProgressIndicator()
//                                 : const Text(
//                                     'Confirm',
//                                     style: TextStyle(
//                                       fontSize: 15,
//                                       color: Appcolors.black,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       SizedBox(
//                         height: 60,
//                         child: Center(
//                           child: Image.asset(Assets.newLogo),
//                         ),
//                       ),
//                       const SizedBox(
//                         height: 50,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:bricksnmix/Controller/auth_controllers/AuthController.dart';
import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class UpiNumberInputScreen extends StatefulWidget {
  final String enteredEmailId;
  const UpiNumberInputScreen({super.key, required this.enteredEmailId});

  @override
  State<UpiNumberInputScreen> createState() => _UpiNumberInputScreenState();
}

class _UpiNumberInputScreenState extends State<UpiNumberInputScreen> {
  final AuthController authController = Get.put(AuthController());
  final TextEditingController otpController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  // Determine if the identifier is email or phone
  bool get isEmail => widget.enteredEmailId.contains('@');

  String get displayIdentifier {
    if (isEmail) {
      return widget.enteredEmailId;
    } else {
      // Format phone number for display
      String phone = widget.enteredEmailId;
      if (phone.startsWith('+91')) {
        return '+91 ${phone.substring(3)}';
      }
      return phone;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.darkSpringGreen,
      body: Container(
        height: double.infinity,
        margin: const EdgeInsets.only(
          top: 40,
          left: 15,
          right: 15,
          bottom: 30,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Appcolors.pureWhite,
            width: 2.0,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Appcolors.pureWhite,
                    ),
                    onPressed: () {
                      Get.back();
                    },
                  ),
                ),
              ),
              const SizedBox(height: 180),
              Padding(
                padding: const EdgeInsets.only(
                  left: 15,
                  right: 15,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 40,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Appcolors.yellowOrange,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 150,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Appcolors.pureWhite,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text(
                                  'Login with OTP',
                                  style: TextStyle(
                                    color: Appcolors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            InkWell(
                              onTap: () {
                                Get.to(() => const Login());
                              },
                              child: const Text(
                                'Login with Password',
                                style: TextStyle(
                                  color: Appcolors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 15),
                      Center(
                        child: Text(
                          isEmail
                              ? "Enter OTP received on your Email ID"
                              : "Enter OTP received on your Phone Number",
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Appcolors.pureWhite,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            isEmail ? Icons.email : Icons.phone,
                            color: Appcolors.yellowOrange,
                            size: 24,
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              displayIdentifier,
                              style: const TextStyle(
                                color: Appcolors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 15),

                      // OTP Input Fields
                      PinCodeTextField(
                        appContext: context,
                        length: 6,
                        controller: otpController,
                        keyboardType: TextInputType.number,
                        animationType: AnimationType.fade,
                        pinTheme: PinTheme(
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(8),
                          fieldHeight: 48,
                          fieldWidth: 50,
                          activeFillColor: Appcolors.pureWhite,
                          inactiveFillColor: Appcolors.pureWhite,
                          selectedFillColor: Appcolors.pureWhite,
                          activeColor: Appcolors.yellowOrange,
                          inactiveColor: Colors.grey,
                          selectedColor: Appcolors.yellowOrange,
                        ),
                        animationDuration: const Duration(milliseconds: 300),
                        enableActiveFill: true,
                        onCompleted: (value) {},
                        onChanged: (value) {},
                      ),
                      const SizedBox(height: 15),
                      const Center(
                        child: Text(
                          "Didn't get the OTP?",
                          style: TextStyle(
                            color: Appcolors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),
                      Center(
                        child: InkWell(
                          onTap: () {
                            authController.requestOtpLogin(
                              widget.enteredEmailId,
                              context,
                            );
                          },
                          child: Text(
                            isEmail
                                ? 'Resend OTP via email'
                                : 'Resend OTP via SMS',
                            style: const TextStyle(
                              color: Appcolors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        height: 40,
                        child: Obx(
                          () => ElevatedButton(
                            onPressed: () async {
                              if (_formKey.currentState!.validate() &&
                                  otpController.text.length == 6) {
                                String otp = otpController.text;
                                authController.verifyOtpLogin(
                                  widget.enteredEmailId,
                                  otp,
                                  context,
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("Invalid OTP")),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Appcolors.yellowOrange,
                              foregroundColor: Appcolors.white,
                              minimumSize: const Size(100, 30),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: authController.isOtpLoading.isTrue
                                ? const CircularProgressIndicator(
                                    color: Appcolors.black,
                                  )
                                : const Text(
                                    'Confirm',
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Appcolors.black,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 60,
                        child: Center(
                          child: Image.asset(Assets.newLogo),
                        ),
                      ),
                      const SizedBox(
                        height: 50,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
