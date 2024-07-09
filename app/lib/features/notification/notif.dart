import 'dart:convert';

import 'package:app/features/services/notification_service.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Notif {
  static NotificationService notificationService = NotificationService();

  static Future<void> onCreate(String datestg) async {
    DateTime date = DateTime.parse(datestg);
    TimeOfDay datetime = TimeOfDay.fromDateTime(date);

    await notificationService.showNotification(
      0,
      'ini notifikasi 1',
      "A new event has been created.",
      jsonEncode({
        "title": 'ini notifikasi 1',
        "eventDate": DateFormat("yyyy-MM-dd").format(date),
        "eventTime": 0,
      }),
    );

    await notificationService.scheduleNotification(
      0,
      'ini notifikasi 1',
      "Reminder for your scheduled event at $datestg",
      date,
      datetime,
      jsonEncode({
        "title": 'ini notifikasi 1',
        "eventDate": DateFormat("yyyy-MM-dd").format(date),
        "eventTime": datetime,
      }),
    );
  }
}
