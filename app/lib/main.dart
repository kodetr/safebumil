import 'package:app/features/notification/notifications.dart';
import 'package:app/routes/app_pages.dart';
import 'package:app/theme/theme.dart';
import 'package:cron/cron.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:logger/logger.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

var logger = Logger(
  printer: PrettyPrinter(),
);

var printer = Logger(
  printer: PrettyPrinter(methodCount: 0),
);

void main() async {
  await dotenv.load(fileName: "assets/.env");
  await GetStorage.init();

  WidgetsFlutterBinding.ensureInitialized();
  await initializeLocalNotifications();

  final cron = Cron();
  cron.schedule(Schedule.parse('0 8 * * *'), () async {
    await checkANCNotifications();
    await checkHPLNotifications();
  });

  // testing notif
  // NotificationService notificationService = NotificationService();
  // await notificationService.init();
  // await notificationService.requestIOSPermissions();

  // print(DateTime.now());
  // Notif.onCreate('2023-11-29');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Pekan Pagi KLU',
      theme: ThemeData(
        scaffoldBackgroundColor: lightBackgroundColor,
        appBarTheme: AppBarTheme(
          backgroundColor: lightBackgroundColor,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: blackColor),
          titleTextStyle: blackTextStyle.copyWith(
            fontSize: 20,
            fontWeight: semiBold,
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      builder: FlutterSmartDialog.init(),
    );
  }
}
