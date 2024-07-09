import 'package:app/core/util/cache_manager.dart';
import 'package:app/features/auth/models/login_response_model.dart';
import 'package:get/get.dart';

class AuthenticationManager extends GetxController with CacheManager {
  final isLogged = false.obs;

  void logOut() {
    isLogged.value = false;
    removeToken();
  }

  void login(LoginResponseModel? response) async {
    isLogged.value = true;
    //Token is cached
    await saveToken(response);
  }

  void checkLoginStatus() {
    final token = getToken();
    if (token != null) {
      isLogged.value = true;
    }
  }
}
