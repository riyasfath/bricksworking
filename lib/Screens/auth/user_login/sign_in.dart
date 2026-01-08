// import 'package:bricksnmix/Controller/auth_controllers/AuthController.dart';
// import 'package:bricksnmix/Screens/auth/privacy_policy_page.dart';
// import 'package:bricksnmix/Screens/auth/user_auth/sign_up/Create_Profile.dart';
// import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
// import 'package:bricksnmix/generated/appColors.dart';
// import 'package:bricksnmix/generated/assets.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class SemiLogin extends StatefulWidget {
//   const SemiLogin({super.key});

//   @override
//   State<SemiLogin> createState() => _SemiLoginState();
// }

// class _SemiLoginState extends State<SemiLogin> {
//   final AuthController authController = Get.put(AuthController());
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _emailController = TextEditingController();
//   bool _isPolicyAccepted = false;

//   @override
//   void initState() {
//     _emailController.clear();
//     super.initState();
//   }

//   @override
//   void dispose() {
//     _emailController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Appcolors.darkSpringGreen,
//       resizeToAvoidBottomInset: true,
//       body: Container(
//         margin: const EdgeInsets.only(top: 40, left: 15, right: 15, bottom: 30),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(color: Appcolors.pureWhite, width: 2.0),
//         ),
//         child: SingleChildScrollView(
//           padding:
//               EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
//           child: Padding(
//             padding:
//                 const EdgeInsets.only(left: 15, top: 40, right: 15, bottom: 20),
//             child: Center(
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SizedBox(height: MediaQuery.of(context).size.height * 0.05),
//                     const Text(
//                       "Sign In",
//                       style: TextStyle(
//                         fontSize: 32,
//                         fontWeight: FontWeight.w600,
//                         color: Appcolors.pureWhite,
//                       ),
//                     ),
//                     const SizedBox(height: 30),

//                     // --- OTP / Password Buttons ---
//                     Container(
//                       height: 40,
//                       padding: const EdgeInsets.all(4),
//                       decoration: BoxDecoration(
//                         color: Appcolors.yellowOrange,
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Row(
//                         children: [
//                           SizedBox(
//                             width: 150,
//                             child: ElevatedButton(
//                               onPressed: () {},
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Appcolors.pureWhite,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                               ),
//                               child: const Text(
//                                 'Login with OTP',
//                                 style: TextStyle(
//                                   color: Appcolors.black,
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.w900,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 8),
//                           InkWell(
//                             onTap: () => Get.to(() => const Login()),
//                             child: const Text(
//                               'Login with Password',
//                               style: TextStyle(
//                                 color: Appcolors.black,
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.w900,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 30),

//                     // --- Email Input Field ---
//                     TextFormField(
//                       cursorColor: Appcolors.black,
//                       controller: _emailController,
//                       keyboardType: TextInputType.emailAddress,
//                       style: const TextStyle(
//                         color: Appcolors.black,
//                         fontSize: 14,
//                         height: 1.5, //  fixes clipping
//                       ),
//                       decoration: const InputDecoration(
//                         hintText: "abcd@gmail.com",
//                         errorStyle: TextStyle(height: 0.1),
//                         hintStyle: TextStyle(
//                           fontSize: 13,
//                           color: Appcolors.textcolor,
//                         ),
//                         filled: true,
//                         fillColor: Appcolors.pureWhite,
//                         isDense: false,
//                         contentPadding: EdgeInsets.symmetric(
//                           vertical: 14.0,
//                           horizontal: 12.0,
//                         ),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.all(Radius.circular(10)),
//                           borderSide: BorderSide.none,
//                         ),
//                       ),
//                       textAlignVertical: TextAlignVertical.center,
//                       validator: (value) {
//                         if (value == null || value.trim().isEmpty) {
//                           return 'Please enter your email';
//                         }
//                         final emailRegex = RegExp(
//                           r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
//                         );
//                         if (!emailRegex.hasMatch(value.trim())) {
//                           return 'Please enter a valid email';
//                         }
//                         return null;
//                       },
//                     ),

//                     const SizedBox(height: 2),

//                     // --- Privacy Policy Checkbox ---
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Checkbox(
//                           value: _isPolicyAccepted,
//                           activeColor: Appcolors.yellowOrange,
//                           onChanged: (value) => setState(() {
//                             _isPolicyAccepted = value ?? false;
//                           }),
//                         ),
//                         Expanded(
//                           child: Wrap(
//                             children: [
//                               const Text(
//                                 "I agree to the ",
//                                 style: TextStyle(
//                                   color: Appcolors.pureWhite,
//                                   fontSize: 12,
//                                 ),
//                               ),
//                               GestureDetector(
//                                 onTap: () => Get.to(() => PrivacyPolicyPage()),
//                                 child: const Text(
//                                   "Privacy Policy",
//                                   style: TextStyle(
//                                     color: Appcolors.yellowOrange,
//                                     fontWeight: FontWeight.bold,
//                                     fontSize: 12,
//                                     decoration: TextDecoration.underline,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 10),

//                     // --- Get OTP Button ---
//                     SizedBox(
//                       width: double.infinity,
//                       height: 45, // slightly taller for better touch target
//                       child: Obx(
//                         () => ElevatedButton(
//                           onPressed: authController.isEmailLoading.isTrue
//                               ? null
//                               : () async {
//                                   if (!_isPolicyAccepted) {
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       const SnackBar(
//                                         content: Text(
//                                           "Please accept the Privacy Policy to continue.",
//                                         ),
//                                       ),
//                                     );
//                                     return;
//                                   }
//                                   if (_formKey.currentState!.validate()) {
//                                     authController.postEmailLogin(
//                                       _emailController.text,
//                                       context,
//                                     );
//                                   } else {
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       const SnackBar(
//                                           content: Text("Invalid email")),
//                                     );
//                                   }
//                                 },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Appcolors.yellowOrange,
//                             foregroundColor: Appcolors.pureWhite,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                           ),
//                           child: authController.isEmailLoading.isTrue
//                               ? const SizedBox(
//                                   height: 20,
//                                   width: 20,
//                                   child: CircularProgressIndicator(
//                                     strokeWidth: 2,
//                                     color: Appcolors.black,
//                                   ),
//                                 )
//                               : const Text(
//                                   'Get OTP',
//                                   style: TextStyle(
//                                     fontSize: 15,
//                                     color: Appcolors.black,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 20),

//                     // --- Footer links ---
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Flexible(
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               InkWell(
//                                 onTap: () => Get.to(() => const Login()),
//                                 child: const Text(
//                                   "SIGN IN ",
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Appcolors.yellowOrange,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ),
//                               const Flexible(
//                                 child: Text(
//                                   "with password",
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     color: Appcolors.pureWhite,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         const Padding(
//                           padding: EdgeInsets.symmetric(horizontal: 8.0),
//                           child: Text(
//                             "Or",
//                             style: TextStyle(
//                               fontSize: 14,
//                               color: Appcolors.pureWhite,
//                               fontWeight: FontWeight.w400,
//                             ),
//                           ),
//                         ),
//                         InkWell(
//                           onTap: () => Get.to(() => const CreateProfile()),
//                           child: const Text(
//                             "Register Now",
//                             style: TextStyle(
//                               fontSize: 14,
//                               color: Appcolors.yellowOrange,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 30),
//                     SizedBox(
//                       height: 60,
//                       child: Center(
//                         child: Image.asset(Assets.newLogo),
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:bricksnmix/Controller/auth_controllers/AuthController.dart';
import 'package:bricksnmix/Screens/auth/privacy_policy_page.dart';
import 'package:bricksnmix/Screens/auth/user_auth/sign_up/Create_Profile.dart';
import 'package:bricksnmix/Screens/auth/user_auth/login.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:bricksnmix/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SemiLogin extends StatefulWidget {
  const SemiLogin({super.key});

  @override
  State<SemiLogin> createState() => _SemiLoginState();
}

class _SemiLoginState extends State<SemiLogin> {
  final AuthController authController = Get.put(AuthController());
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _identifierController = TextEditingController();
  bool _isPolicyAccepted = false;

  @override
  void initState() {
    _identifierController.clear();
    super.initState();
  }

  @override
  void dispose() {
    _identifierController.dispose();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.darkSpringGreen,
      resizeToAvoidBottomInset: true,
      body: Container(
        margin: const EdgeInsets.only(top: 40, left: 15, right: 15, bottom: 30),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Appcolors.pureWhite, width: 2.0),
        ),
        child: SingleChildScrollView(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Padding(
            padding:
                const EdgeInsets.only(left: 15, top: 40, right: 15, bottom: 20),
            child: Center(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                    const Text(
                      "Sign In",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                        color: Appcolors.pureWhite,
                      ),
                    ),
                    const SizedBox(height: 30),

                    // --- OTP / Password Buttons ---
                    Container(
                      height: 40,
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Appcolors.yellowOrange,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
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
                            onTap: () => Get.to(() => const Login()),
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
                    const SizedBox(height: 30),

                    // --- Email/Phone Input Field ---
                    TextFormField(
                      cursorColor: Appcolors.black,
                      controller: _identifierController,
                      keyboardType: TextInputType.text,
                      style: const TextStyle(
                        color: Appcolors.black,
                        fontSize: 14,
                        height: 1.5,
                      ),
                      decoration: const InputDecoration(
                        hintText: "Enter email or phone number",
                        errorStyle: TextStyle(height: 0.1),
                        hintStyle: TextStyle(
                          fontSize: 13,
                          color: Appcolors.textcolor,
                        ),
                        filled: true,
                        fillColor: Appcolors.pureWhite,
                        isDense: false,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 14.0,
                          horizontal: 12.0,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      textAlignVertical: TextAlignVertical.center,
                      validator: (value) {
                        return authController.validateIdentifier(value ?? '');
                      },
                    ),

                    const SizedBox(height: 2),

                    // --- Privacy Policy Checkbox ---
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Checkbox(
                          value: _isPolicyAccepted,
                          activeColor: Appcolors.yellowOrange,
                          onChanged: (value) => setState(() {
                            _isPolicyAccepted = value ?? false;
                          }),
                        ),
                        Expanded(
                          child: Wrap(
                            children: [
                              const Text(
                                "I agree to the ",
                                style: TextStyle(
                                  color: Appcolors.pureWhite,
                                  fontSize: 12,
                                ),
                              ),
                              GestureDetector(
                                onTap: () => Get.to(() => PrivacyPolicyPage()),
                                child: const Text(
                                  "Privacy Policy",
                                  style: TextStyle(
                                    color: Appcolors.yellowOrange,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // --- Get OTP Button ---
                    SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: Obx(
                        () => ElevatedButton(
                          onPressed: authController.isEmailLoading.isTrue
                              ? null
                              : () async {
                                  if (!_isPolicyAccepted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Please accept the Privacy Policy to continue.",
                                        ),
                                      ),
                                    );
                                    return;
                                  }
                                  if (_formKey.currentState!.validate()) {
                                    authController.requestOtpLogin(
                                      _identifierController.text,
                                      context,
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text("Invalid input")),
                                    );
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Appcolors.yellowOrange,
                            foregroundColor: Appcolors.pureWhite,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: authController.isEmailLoading.isTrue
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Appcolors.black,
                                  ),
                                )
                              : const Text(
                                  'Get OTP',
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

                    // --- Footer links ---
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Flexible(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              InkWell(
                                onTap: () => Get.to(() => const Login()),
                                child: const Text(
                                  "SIGN IN ",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Appcolors.yellowOrange,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const Flexible(
                                child: Text(
                                  "with password",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Appcolors.pureWhite,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            "Or",
                            style: TextStyle(
                              fontSize: 14,
                              color: Appcolors.pureWhite,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () => Get.to(() => const CreateProfile()),
                          child: const Text(
                            "Register Now",
                            style: TextStyle(
                              fontSize: 14,
                              color: Appcolors.yellowOrange,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),
                    SizedBox(
                      height: 60,
                      child: Center(
                        child: Image.asset(Assets.newLogo),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
