import 'package:app/core/util/auth_manager.dart';
import 'package:app/features/home/homepage.dart';
import 'package:app/features/auth/login_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoard extends StatelessWidget {
  const OnBoard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    AuthenticationManager _authManager = Get.find();

    return Obx(() {
      return _authManager.isLogged.value ? HomePage() : const LoginView();
    });
  }
}
