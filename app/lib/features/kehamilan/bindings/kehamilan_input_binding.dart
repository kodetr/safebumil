import 'package:app/features/kehamilan/controllers/kehamilan_input_controller.dart';
import 'package:get/get.dart';

class KehamilanInputBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KehamilanInputController>(
      () => KehamilanInputController(),
    );
  }
}
