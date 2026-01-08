import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConfig {
  static String baseUrl =
      dotenv.env['SERVER_URL'] ?? 'https://backend.bricksnmix.com';
  static const Map<String, String> countryBaseUrls = {
    'IN': 'https://india.api.com',
    'AE': 'https://uae.api.com',
    'US': 'https://us.api.com',
  };
  // UAT/Test base URL for new OTP features
  static String testBaseUrl =
      dotenv.env['TEST_SERVER_URL'] ?? 'https://uat-backend.bricksnmix.com';
  static String sellerUrl =
      dotenv.env['SELLER_URL'] ?? 'https://www.bricksnmix.com/seller';
}
