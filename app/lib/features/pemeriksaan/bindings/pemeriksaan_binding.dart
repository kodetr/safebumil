import 'package:app/features/pemeriksaan/controllers/pemeriksaan_controller.dart';
import 'package:get/get.dart';

class PemeriksaanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PemeriksaanController>(
      () => PemeriksaanController(),
    );
  }
}
