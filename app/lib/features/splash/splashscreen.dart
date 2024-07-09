import 'package:app/core/util/auth_manager.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../views/onboard.dart';

class SplashPage extends GetView {
  final AuthenticationManager _authmanager = Get.put(AuthenticationManager());

  SplashPage({super.key});

  Future<void> initializeSettings() async {
    _authmanager.checkLoginStatus();
    await Future.delayed(const Duration(seconds: 2));
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: initializeSettings(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return waitingView();
        } else {
          if (snapshot.hasError) {
            return errorView(snapshot);
          } else {
            return const OnBoard();
          }
        }
      },
    );
  }

  Scaffold errorView(AsyncSnapshot<Object?> snapshot) {
    return Scaffold(body: Center(child: Text('Error: ${snapshot.error}')));
  }

  Scaffold waitingView() {
    return Scaffold(
        body: Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 100,
            child: Image.asset("assets/images/klu.png"),
          ),
          SizedBox(
            width: 100,
            height: 100,
            child: Image.asset("assets/images/germas.png"),
          ),
        ],
      ),
    ));
  }
}
