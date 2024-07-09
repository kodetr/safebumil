import 'package:app/features/pasien/controllers/pasien_input_controller.dart';
import 'package:get/get.dart';

class PasienInputBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PasienInputController>(
      () => PasienInputController(),
    );
  }
}
