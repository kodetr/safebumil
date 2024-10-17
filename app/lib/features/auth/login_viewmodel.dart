import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../core/util/auth_manager.dart';
import 'models/login_request_model.dart';
import 'services/login_service.dart';
import 'services/sync_all.dart';

class LoginViewModel extends GetxController {
  late final LoginService _loginService;
  late final AuthenticationManager _authManager;

  @override
  void onInit() {
    super.onInit();
    _loginService = Get.put(LoginService());
    _authManager = Get.find();

    AwesomeNotifications().isNotificationAllowed().then((isAllowed) {
      if (!isAllowed) {
        Get.defaultDialog(
            title: 'Notifikasi',
            middleText: 'Izinkan Aplikasi ini mengirim notifikasi',
            textCancel: 'cancel',
            textConfirm: 'OK',
            cancelTextColor: Colors.grey,
            confirmTextColor: Colors.white,
            onCancel: () {
              Get.back();
            },
            onConfirm: () {
              AwesomeNotifications()
                  .requestPermissionToSendNotifications()
                  .then((_) => Get.back());
            });
      }
    });
  }

  Future<void> loginUser(
      BuildContext context, String email, String password) async {
    SmartDialog.showLoading();
    // SyncAll().getAllData(); // TODO SINKRON semua data
    final response = await _loginService
        .fetchLogin(LoginRequestModel(email: email, password: password));

    if (response != null) {
      /// Set isLogin to true
      _authManager.login(response);
      SmartDialog.dismiss();
    } else {
      /// Show user a dialog about the error response
      Get.defaultDialog(
          middleText: 'User not found!',
          textConfirm: 'OK',
          confirmTextColor: Colors.white,
          onConfirm: () {
            Get.back();
          });
      SmartDialog.dismiss();
    }
  }
}
