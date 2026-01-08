import 'package:bricksnmix/utils/config.dart';

class ApiConstants {
  static String SERVER_URL = ApiConfig.baseUrl;
  static String TEST_SERVER_URL = ApiConfig.testBaseUrl;

  // Get Session id
  static String getSessionIdEndPoint = '$SERVER_URL/accounts/create-sessionid/';
  static String sendDeviceTokenEndpoint =
      '$SERVER_URL/accounts/register-device-token/';

  // HomePage Contact Details
  static String nearestSuppliersEndpoint({
    required double latitude,
    required double longitude,
    required int radius,
  }) =>
      '$SERVER_URL/products/nearest-supplier/?latitude=$latitude&longitude=$longitude&radius=$radius';

  static String homePageContactDetailsEndpoint =
      '$SERVER_URL/accounts/superadmin-contacts/';
  static String bannersEndpoint = '$SERVER_URL/products/banners/';
  static String sponsorsEndpoint = '$SERVER_URL/products/sponsored/';
  static String sponsorProductEndpoint(int sponsorId) =>
      '$SERVER_URL/products/sponsored/$sponsorId/';
  static String bannerProductEndpoint(int bannerId) =>
      '$SERVER_URL/products/banners/$bannerId/';

  // Homepage
  static String trendingBrandsEndpoint =
      '$SERVER_URL/products/trending-brands/';
  static String brandEndpoint = '$SERVER_URL/products/brand/';
  static String brandProductEndpoint(int brandId) =>
      '$SERVER_URL/products/brand/$brandId/';
  static String trendingProductsEndpoint = '$SERVER_URL/products/trending/';
  static String topRatedProductsEndpoint = '$SERVER_URL/products/top-rated/';
  static String fastMovingProductsEndpoint =
      '$SERVER_URL/products/fast-moving/';
  static String offerProductsEndpoint = '$SERVER_URL/products/special-offers/';

  // Notification
  static String notificationEndpoint = '$SERVER_URL/orders/notifications/';
  static String readUnreadnotifiEndpoint(int notificationId) =>
      '$SERVER_URL/orders/notifications/mark-as-read/$notificationId/';

  // Category
  static String getCategoriesbottomEndpoint = '$SERVER_URL/categories/';
  static String getProductByCategoryEndpoint(int categoryId) =>
      '$SERVER_URL/categories/$categoryId/products/';
  static String categoryBannerEndpoint = '$SERVER_URL/categories/banners/';
  static String getAllSubCategoriesEndpoint =
      '$SERVER_URL/categories/subcategories/';
  static String getProductBySubCategoryEndpoint(int categoryId) =>
      '$SERVER_URL/categories/subcategories/$categoryId/product/';

  static String getSubCategoryWithCategoryId(int categoryId) =>
      '$SERVER_URL/categories/$categoryId/subcategory/';

  static String getProductwithSubCategoryId(int categoryId) =>
      '$SERVER_URL/categories/subcategories/$categoryId/product/';

  static String getProductwithCategoryId(int categoryId) =>
      '$SERVER_URL/categories/$categoryId/products/';

  // Auth - NEW OTP ENDPOINTS (Email & Phone) - Using TEST URL
  static String requestOtpLoginEndpoint =
      '$TEST_SERVER_URL/accounts/otp/login/request/';
  static String verifyOtpLoginEndpoint =
      '$TEST_SERVER_URL/accounts/otp/login/verify/';

  // Auth
  static String userSignInEndpoint = '$SERVER_URL/accounts/login/';
  static String logoutEndpoint = '$SERVER_URL/accounts/logout/';
  static String userProfileEndpoint = '$SERVER_URL/accounts/profile-update/';
  static String firstNameCreateEndpoint =
      '$SERVER_URL/accounts/firstname/create/';
  static String customerSignupEndpoint =
      '$SERVER_URL/accounts/customer/signup/';
  static String userSimpleProfileEndpoint =
      '$SERVER_URL/accounts/simple-profile/';
  static String requestEmailLoginEndpoint =
      '$SERVER_URL/accounts/otp/login/request/';
  static String otpVerifyEndpoint = '$SERVER_URL/accounts/otp/login/verify/';

  // Get all products
  static String getSimilarProductEndpoint =
      '$SERVER_URL/products/similar-products/';
  static String getSingleProductEndpoint(int productId) =>
      '$SERVER_URL/products/$productId/';
  static String getMinimumQuantityEndpoint(int productId) =>
      '$SERVER_URL/products/$productId/minimum-quantity/';
  static String getAllProductEndPoint = '$SERVER_URL/products/';

  // Cart
  static String getCartEndpoint = '$SERVER_URL/orders/cart/';
  static String addToCartEndpoint = '$SERVER_URL/orders/cart/';
  static String deleteFromCartEndpoint = '$SERVER_URL/orders/cart/';
  static String updateCartQuantityEndpoint = '$SERVER_URL/orders/update-cart/';

  // Address
  static String addAddressEndpoint = '$SERVER_URL/accounts/addresses/';
  static String deleteAddressByIdEndpoint(int addressId) =>
      '$SERVER_URL/accounts/addresses/$addressId/';
  static String getAddressByIdEndpoint(int addressId) =>
      '$SERVER_URL/accounts/addresses/$addressId/';
  static String updateAddressEndpoint(int addressId) =>
      '$SERVER_URL/accounts/addresses/$addressId/';
  static String selectDeliveryAddressEndpoint =
      '$SERVER_URL/accounts/select-delivery/';

  // Orders
  static String getAllOrdersEndpoint = '$SERVER_URL/orders/';
  static String getPendingOrdersEndpoint = '$SERVER_URL/orders/?status=pending';
  static String getDeliveredOrdersEndpoint =
      '$SERVER_URL/orders/?status=delivered';
  static String getCancelledOrdersEndpoint =
      '$SERVER_URL/orders/?status=cancelled';
  static String getOrderByIdEndpoint(int orderId) =>
      '$SERVER_URL/orders/$orderId';
  static String orderSummaryEndpoint = '$SERVER_URL/orders/checkout/';
  static String placeOrderEndpoint = '$SERVER_URL/orders/place-order/';
  static String cancelOrderEndpoint(String orderId, int productId) =>
      '$SERVER_URL/orders/$orderId/$productId/cancel/';

  // Services
  static String searchProductsEndpoint = '$SERVER_URL/products/search/';
  static String getProductByBrandIdEndpoint(int brandId) =>
      '$SERVER_URL/products/search/brand/$brandId/';
  static String searchCategoriesEndpoint = '$SERVER_URL/products/search/';
  static String searchShoppingCategoriesEndpoint =
      '$SERVER_URL/products/search/';
  static String searchOfferProductEndpoint =
      '$SERVER_URL/products/search/special-offers/';

  // Wishlist
  static String addToWishlistEndpoint = '$SERVER_URL/products/wishlist/';
  static String deleteProductFromWishlistEndpoint(int productId) =>
      '$SERVER_URL/products/wishlist/$productId/';
  static String addToWishlistFromCartEndpoint =
      '$SERVER_URL/products/cart-wishlist/';

  // Rating (dout)
  static String addProductReviewsEndPoint = '$SERVER_URL/products/reviews/';
  static String getProductReviewsEndPoint(int productId) =>
      '$SERVER_URL/products/reviews/$productId/';
  static String addAppRatingEndPoint =
      '$SERVER_URL/accounts/app-feedback/create/';

  // seller
  static String sellerSignupEndpoint = '$SERVER_URL/accounts/seller-signup/';
  static String sellerLogoutEndpoint = '$SERVER_URL/accounts/api/v2/logout/';
  static String getProductsEndpoint = '$SERVER_URL/accounts/product/';
  static String updateProductStockEndpoint(int productId) =>
      '$SERVER_URL/accounts/product/$productId/';
  static String deleteProductByIdEndpoint(int productId) =>
      '$SERVER_URL/accounts/product/$productId/';
  static String addProductEndpoint = '$SERVER_URL/accounts/product/';
  static String getCategoriesEndpoint = '$SERVER_URL/accounts/categories/';
  static String getSubcategoriesEndpoint(int categoryId) =>
      '$SERVER_URL/accounts/categories/$categoryId/';

  // Forgot password
  static String requestOtpEndpoint =
      '$SERVER_URL/accounts/password-reset/request-otp/';
  static String verifyOtpEndpoint =
      '$SERVER_URL/accounts/password-reset/verify-otp/';
  static String resetPasswordEndpoint =
      '$SERVER_URL/accounts/password-reset/reset/';

  // Nearest Suppliers
  static String supplierBrandEndpoint(int supplierId) =>
      '$SERVER_URL/products/nearest-supplier/$supplierId/brands/';
  static String sponsorsBySupplierIdEndpoint(int supplierId) =>
      '$SERVER_URL/products/nearest-supplier/$supplierId/banners/';
  static String getAllProductBySupplierIdEndpoint(int supplierId) =>
      '$SERVER_URL/products/all-sellers/$supplierId/';
  static String getOfferProductBySupplierIdEndpoint(int supplierId) =>
      '$SERVER_URL/products/nearest-supplier/$supplierId/special-offers/';

  // Country
  static String countriesEndpoint = '$SERVER_URL/accounts/countries/';
  static String statesEndpoint = '$SERVER_URL/accounts/states/';

  // organisation
  static String organizationEndpoint = '$SERVER_URL/accounts/organization/';

  // change password
  static String changePasswordSendOtpEndpoint =
      '$SERVER_URL/accounts/password/send-otp/';
  static String changePasswordVerifyOtpEndpoint =
      '$SERVER_URL/accounts/password/verify-otp/';
  static String changePasswordSetPasswordEndpoint =
      '$SERVER_URL/accounts/password/set/';

  // delete account
  static String deleteAccountEndpoint = '$SERVER_URL/accounts/delete-account/';

  // agent code
  static String addAgentCodeEndpoint = '$SERVER_URL/accounts/agent/';

  // Payment Gateway
  static String razorpayInitiateEndpoint =
      '$SERVER_URL/orders/place-order/razorpay/initiate/';
  static String razorpayConfirmEndpoint =
      '$SERVER_URL/orders/place-order/razorpay/confirm/';
}
