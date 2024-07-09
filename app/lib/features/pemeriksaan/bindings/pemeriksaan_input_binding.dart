import 'package:app/features/pemeriksaan/controllers/pemeriksaan_input_controller.dart';
import 'package:get/get.dart';

class PemeriksaanInputBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PemeriksaanInputController>(
      () => PemeriksaanInputController(),
    );
  }
}
