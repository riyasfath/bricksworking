import 'package:bricksnmix/Controller/RatingController.dart';
import 'package:bricksnmix/Controller/auth_controllers/AccessController.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/showLoginRequiredBottomSheet.dart';
import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

void RateUsPopup(BuildContext context,
    {required VoidCallback onConfirmLogout}) {
  double selectedRating = 0.0;
  final RatingController ratingController = Get.put(RatingController());
  final AccessController accessController = Get.find<AccessController>();

  showGeneralDialog(
    context: context,
    pageBuilder: (context, animation1, animation2) {
      return Container();
    },
    transitionDuration: const Duration(milliseconds: 300),
    transitionBuilder: (context, a1, a2, widget) {
      return ScaleTransition(
        scale: Tween<double>(begin: 0.5, end: 1.0).animate(a1),
        child: FadeTransition(
          opacity: Tween<double>(begin: 0.5, end: 1.0).animate(a1),
          child: AlertDialog(
            backgroundColor: Appcolors.pureWhite,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "RATE US",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: const Icon(Icons.close),
                )
              ],
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(13.0),
            ),
            content: SizedBox(
              height: 130,
              width: 400,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(
                    height: 25,
                  ),
                  const Text(
                    "Are you satisfied with",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    "Bricksnmix",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Appcolors.forestGreen,
                    ),
                  ),

                  // RatingBar.builder(
                  //   initialRating: 1,
                  //   minRating: 1,
                  //   direction: Axis.horizontal,
                  //   allowHalfRating: true,
                  //   itemCount: 5,
                  //   itemBuilder: (context, _) => const Icon(
                  //     Icons.star,
                  //     color: Appcolors.forestGreen,
                  //   ),
                  //   onRatingUpdate: (rating) {
                  //     selectedRating = rating;
                  //   },
                  // ),
                  Obx(
                    () => RatingBar.builder(
                      initialRating: ratingController.appRating.value == 0
                          ? 1
                          : ratingController.appRating.value,
                      minRating: 1,
                      allowHalfRating: true,
                      itemCount: 5,
                      itemBuilder: (context, _) => const Icon(
                        Icons.star,
                        color: Appcolors.forestGreen,
                      ),
                      onRatingUpdate: (rating) {
                        selectedRating = rating;
                      },
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              InkWell(
                onTap: () {
                  Get.back();
                },
                child: Container(
                  height: 40,
                  width: 90,
                  decoration: BoxDecoration(
                    color: Appcolors.pureWhite,
                    border: Border.all(color: Appcolors.grey),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Center(
                    child: Text(
                      "Later",
                      style: TextStyle(
                        color: Appcolors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  if (accessController.checkingIsLoggedIn.isTrue) {
                    ratingController.addAppReview(selectedRating);
                    Get.back();
                  } else {
                    showLoginRequiredBottomSheet(context);
                  }
                },
                child: Obx(
                  () => Container(
                    height: 40,
                    width: 90,
                    decoration: BoxDecoration(
                      color: accessController.checkingIsLoggedIn.isTrue
                          ? Appcolors.forestGreen
                          : Appcolors.grey,
                      border: Border.all(color: Appcolors.grey),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: const Center(
                      child: Text(
                        "Rate",
                        style: TextStyle(
                          color: Appcolors.pureWhite,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      );
    },
  );
}
