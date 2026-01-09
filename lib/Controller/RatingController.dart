import 'package:bricksnmix/Custom_Widget/snackbar/failure_snackbar.dart';
import 'package:bricksnmix/Custom_Widget/snackbar/success_snackbar.dart';
import 'package:bricksnmix/Screens/Home.dart';
import 'package:bricksnmix/domain/reviewModel.dart';
import 'package:bricksnmix/services/rating_services.dart';
import 'package:get/get.dart';

class RatingController extends GetxController {
  RxBool addReviewLoading = false.obs;
  RxBool getReviewLoading = false.obs;
  bool loading = false;
  RxDouble appRating = 0.0.obs;
  var reviewList = <ReviewModel>[].obs;

  Future<void> addReview(
    pProductId,
    pRating,
    pComments,
  ) async {
    try {
      addReviewLoading(true);

      String? errorMessage = await RatingServices.addReview(
        pProductId,
        pRating,
        pComments,
      );

      if (errorMessage == null) {
        showCustomSnackbar('Review added successfully');

        Get.to(() => const HomeScreen());
      } else {
        showFailureSnackbar('Error', errorMessage);
      }
    } catch (error) {
      showFailureSnackbar('Error', 'Failed To Add Review');
    } finally {
      addReviewLoading(false);
    }
  }

  Future<void> getReviews(productId) async {
    try {
      getReviewLoading(true);
      List<ReviewModel> reviewItems =
          await RatingServices.getReviews(productId);
      if (reviewItems.isNotEmpty) {
        reviewList.value = reviewItems;
      } else {
        reviewList.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      getReviewLoading(false);
    }
  }

  Future<void> addAppReview(pRating) async {
    try {
      addReviewLoading(true);

      String? errorMessage = await RatingServices.addAppReview(pRating);

      if (errorMessage == null) {
        showCustomSnackbar('App Review added successfully');
        appRating.value = pRating;
        Get.to(() => const HomeScreen());
      } else {
        showFailureSnackbar('Error', errorMessage);
      }
    } catch (error) {
      showFailureSnackbar('Error', 'Failed To Add App Review');
    } finally {
      addReviewLoading(false);
    }
  }
}
