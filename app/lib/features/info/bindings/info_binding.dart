import 'package:app/features/info/controllers/info_controller.dart';
import 'package:get/get.dart';

class InfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<InfoController>(
      () => InfoController(),
    );
  }
}
