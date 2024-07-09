import 'package:app/core/config/api.dart';
import 'package:app/core/util/cache_manager.dart';
import 'package:app/features/home/model/pasien_response_model.dart';
import 'package:get/get_connect.dart';
import 'package:get/get_connect/http/src/status/http_status.dart';

class PasienService extends GetConnect with CacheManager {
  Future<PasienResponseModel?> fetchPasien() async {
    final token = getToken();
    final response = await get(Api.pasien, headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    });

    if (response.statusCode == HttpStatus.ok) {
      return PasienResponseModel.fromJson(response.body);
    } else {
      return null;
    }
  }
}
