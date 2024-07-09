import 'package:app/core/helper/sql_helper.dart';
// import 'package:app/features/notification/controllers/notification_data_controller.dart';
import 'package:app/widget/times.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sqflite/sqflite.dart';

Future<void> initializeLocalNotifications() async {
  AwesomeNotifications().initialize(
      'resource://drawable/icon', // icon for your app notification
      [
        NotificationChannel(
            channelKey: 'key1',
            channelName: 'Peta Digital',
            channelDescription: "Notification",
            defaultColor: const Color(0XFF9050DD),
            ledColor: Colors.white,
            playSound: true,
            enableLights: true,
            enableVibration: true),
        NotificationChannel(
            channelKey: 'scheduled_channel',
            channelName: 'Scheduled Notifications',
            channelDescription: 'Scheduled Notifications',
            defaultColor: Colors.teal,
            locked: true,
            importance: NotificationImportance.High,
            playSound: true,
            enableLights: true,
            enableVibration: true)
      ]);
}

Future<void> remainderNotification() async {
  AwesomeNotifications().createNotification(
      content: NotificationContent(
          id: 1,
          channelKey: 'key1',
          title: 'Jadwal Hari ini',
          body: 'Silahkan cek Pasien / Bumil yang perlu dikunjungi'));
}

Future<void> createReminderNotification(
    NotificationWeekAndTime notificationSchedule,
    String strtitle,
    String strbody) async {
  await AwesomeNotifications().createNotification(
    content: NotificationContent(
      id: createUniqueId(),
      channelKey: 'scheduled_channel',
      title: strtitle,
      body: strbody,
      notificationLayout: NotificationLayout.Default,
    ),
    actionButtons: [
      NotificationActionButton(
        key: 'MARK_DONE',
        label: 'Tandai Selesai',
      ),
    ],
    schedule: NotificationCalendar(
      weekday: notificationSchedule.dayOfTheWeek,
      hour: notificationSchedule.timeOfDay.hour,
      minute: notificationSchedule.timeOfDay.minute,
      second: 0,
      millisecond: 0,
    ),
  );
}

SQLHelper database = SQLHelper.instance;
Future<void> checkANCNotifications() async {
  Database db = await database.db;

  DateTime now = DateTime.now();
  String today = DateFormat('yyyy-MM-dd').format(now);

  // List<Map<String, dynamic>> anc = await db.query(
  //   'tbl_periksa',
  //   where: 'tanggal_anc_selanjutnya = ?',
  //   whereArgs: [today],
  // );

  List<Map<String, dynamic>> anc = await db.rawQuery(
    '''
      SELECT tbl_pasien.*
      FROM tbl_pasien
      JOIN tbl_kehamilan ON tbl_pasien.id = tbl_kehamilan.pasien_id
      JOIN tbl_periksa ON tbl_kehamilan.id = tbl_periksa.kehamilan_id
      WHERE tbl_periksa.tanggal_anc_selanjutnya = ?
    ''',
    [today],
  );

  for (var todo in anc) {
    print(todo['id']);
    String title = todo['nama'].toString();
    String body = 'Due today!';
    createNotification(title, body);
  }
}

Future<void> checkHPLNotifications() async {
  Database db = await database.db;

  DateTime now = DateTime.now().add(Duration(days: 50));
  String today = DateFormat('yyyy-MM-dd').format(now);
  print(today);

  List<Map<String, dynamic>> hpl = await db.rawQuery(
    '''
      SELECT tbl_pasien.*
      FROM tbl_pasien
      JOIN tbl_kehamilan ON tbl_pasien.id = tbl_kehamilan.pasien_id
      WHERE tbl_kehamilan.hpl = ?
    ''',
    [today],
  );

  for (var todo in hpl) {
    String title = todo['nama'].toString();
    String body = 'HPL today!';
    createNotification(title, body);
  }
}

Future<void> createNotification(String title, String body) async {
  AwesomeNotifications().createNotification(
    content: NotificationContent(
      id: createUniqueId(),
      channelKey: 'key1',
      title: title,
      body: body,
    ),
  );
}

Future<void> onActionReceivedMethod(ReceivedAction receivedAction) async {
  debugPrint('onActionReceivedMethod');
  final payload = receivedAction.payload ?? {};
  if (payload["navigate"] == "true") {
    // Get.toNamed(Routes.SETTING);
    // NotificationDataController().navigateToDetailsPage();
  }
}
