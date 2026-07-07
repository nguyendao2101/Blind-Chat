import '../di/service_locator.dart';
import '../services/local_services.dart';

class AuthManager {
  AuthManager._();

  static bool get isLoggedIn {
    final token = getIt<LocalServices>().getAccessToken();
    return token != null && token.isNotEmpty;
  }

  static Future<void> saveTokens({
    required String accessToken,
    String? refreshToken,
  }) async {
    final localServices = getIt<LocalServices>();
    await localServices.setAccessToken(accessToken);
    if (refreshToken != null) {
      await localServices.setRefreshToken(refreshToken);
    }
  }

  static Future<void> logout() async {
    await getIt<LocalServices>().clearTokens();
  }
}
