import 'package:app/routes/app_pages.dart';
import 'package:app/theme/extention.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/util/auth_manager.dart';
import '../theme/light_color.dart';

class MyAppbar extends StatelessWidget implements PreferredSizeWidget {
  const MyAppbar({super.key});
  @override
  Size get preferredSize => const Size.fromHeight(50);

  @override
  Widget build(BuildContext context) {
    final AuthenticationManager _authManager = Get.find();
    return AppBar(
      elevation: 0,
      leading: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(13)),
        child: Container(
          decoration: BoxDecoration(),
          child: Image.asset("assets/images/icon.png", fit: BoxFit.contain),
        ),
      ).p(8),
      actions: <Widget>[
        const Icon(
          Icons.notifications_none,
          size: 30,
          color: LightColor.grey,
        ),
        IconButton(
          onPressed: () {
            Get.toNamed(Routes.SETTING);
          },
          icon: const Icon(Icons.settings),
          color: LightColor.grey,
        )
        // GestureDetector(
        //   onTap: () {
        //     Get.toNamed(Routes.SETTING);
        //   },
        //   child: ClipRRect(
        //     borderRadius: const BorderRadius.all(Radius.circular(13)),
        //     child: Container(
        //       decoration: BoxDecoration(),
        //       child: Image.asset("assets/images/icon.png", fit: BoxFit.fill),
        //     ),
        //   ).p(8),
        // )
      ],
    );
  }
}
