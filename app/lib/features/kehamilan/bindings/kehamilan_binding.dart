import 'package:app/features/kehamilan/controllers/kehamilan_controller.dart';
import 'package:get/get.dart';

class KehamilanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KehamilanController>(
      () => KehamilanController(),
    );
  }
}
