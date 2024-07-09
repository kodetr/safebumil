import 'package:app/core/helper/sql_helper.dart';
import 'package:app/features/home/model/pasien_response_model.dart';
import 'package:app/services/pasien_service.dart';
import 'package:app/services/user_service.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  late final UserService _userService;
  late final PasienService _pasienService;
  List<Data>? pasienData = [];

  @override
  void onInit() {
    super.onInit();
    _userService = Get.put(UserService());
    _pasienService = Get.put(PasienService());
  }

  Future<void> getUser() async {
    final response = await _userService.fetchUser();

    if (response != null) {
      response.email;
    } else {}
  }

  Future<void> getPasien() async {
    final response = await _pasienService.fetchPasien();

    if (response != null) {
    } else {}
  }
}
