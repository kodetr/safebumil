import 'package:app/features/notification/notifications.dart';
import 'package:app/routes/app_pages.dart';
import 'package:app/theme/snackbar.dart';
import 'package:app/widget/times.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/util/auth_manager.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final AuthenticationManager authManager = Get.find();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),
      backgroundColor: const Color(0xfff6f6f6),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 400),
          child: ListView(
            children: [
              _SingleSection(
                title: "General",
                children: [
                  _CustomListTile(
                    title: "About App",
                    icon: CupertinoIcons.device_phone_portrait,
                    onTapCallback: () {
                      showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AboutDialog(
                              applicationIcon: Image.asset(
                                "assets/images/icon.png",
                                width: 64,
                                height: 64,
                              ),
                              applicationName: 'Pekan Pagi',
                              applicationVersion: '1.0.0',
                            );
                          });
                    },
                  ),
                  const _CustomListTile(
                      title: "System Apps Updater",
                      icon: CupertinoIcons.cloud_download),
                  _CustomListTile(
                    title: "Reminder",
                    icon: CupertinoIcons.clock,
                    onTapCallback: () async {
                      NotificationWeekAndTime? pickedSchedule =
                          await pickSchedule(context);

                      if (pickedSchedule != null) {
                        createReminderNotification(pickedSchedule, 'Pengingat',
                            'Hari ini saya ada kunjungan');
                      }
                    },
                  ),
                  _CustomListTile(
                      title: "Download Data",
                      icon: CupertinoIcons.cloud_download,
                      onTapCallback: () {
                        Navigator.pushNamed(context, 'download-data');
                      }),
                ],
              ),
              _SingleSection(
                title: "Privacy and Security",
                children: [
                  _CustomListTile(
                    title: "Notification",
                    icon: CupertinoIcons.bell,
                    trailing: CupertinoSwitch(value: true, onChanged: (val) {}),
                  ),
                ],
              ),
              _SingleSection(
                title: "LOGOUT",
                children: [
                  ListTile(
                    tileColor: Colors.white,
                    textColor: Colors.red,
                    iconColor: Colors.red,
                    title: const Text('Logout'),
                    leading: const Icon(Icons.logout_sharp),
                    trailing: const Icon(CupertinoIcons.forward, size: 18),
                    onTap: () {
                      CustomSnackBar.showConfirmationDialog(
                        context,
                        'Yakin ingin Logout!',
                        () {
                          authManager.logOut();
                          Get.offAllNamed(Routes.SPLASH);
                        },
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CustomListTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget? trailing;
  final VoidCallback? onTapCallback;

  const _CustomListTile({
    Key? key,
    required this.title,
    required this.icon,
    this.trailing,
    this.onTapCallback,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      leading: Icon(icon),
      trailing: trailing ?? const Icon(CupertinoIcons.forward, size: 18),
      onTap: onTapCallback,
    );
  }
}

class _SingleSection extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _SingleSection({
    Key? key,
    required this.title,
    required this.children,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            title.toUpperCase(),
            style: Theme.of(context)
                .textTheme
                .displaySmall
                ?.copyWith(fontSize: 16),
          ),
        ),
        Container(
          width: double.infinity,
          color: Colors.white,
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }
}
