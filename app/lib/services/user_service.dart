import 'package:app/core/config/api.dart';
import 'package:app/core/util/cache_manager.dart';
import 'package:app/features/home/model/user_response_model.dart';
import 'package:get/get_connect.dart';
import 'package:get/get_connect/http/src/status/http_status.dart';

class UserService extends GetConnect with CacheManager {
  Future<UserResponseModel?> fetchUser() async {
    final token = getToken();
    final response = await get(Api.user, headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    });

    if (response.statusCode == HttpStatus.ok) {
      return UserResponseModel.fromJson(response.body);
    } else {
      return null;
    }
  }
}
