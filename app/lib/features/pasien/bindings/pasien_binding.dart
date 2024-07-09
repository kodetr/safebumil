import 'package:app/features/pasien/controllers/pasien_controller.dart';
import 'package:get/get.dart';

class PasienBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PasienController>(
      () => PasienController(),
    );
  }
}
