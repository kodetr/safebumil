import 'package:app/features/maps/controllers/map_controller.dart';
import 'package:get/get.dart';

class MapBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MapGetxController>(
      () => MapGetxController(),
    );
  }
}
