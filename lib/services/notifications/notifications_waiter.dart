import 'dart:io';

import 'package:quroosh_menu/controller/cart_controller/cart_controller.dart';
import 'package:go_router/go_router.dart';

import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:provider/provider.dart';

import '../../controller/helper/route_helper.dart';
import '../../root/root_management.dart';
import '../../view/screen/home_screen/home_screen.dart';

final StreamController<String?> selectNotificationStream =
StreamController<String?>.broadcast();
class NotificationService {
  final FlutterLocalNotificationsPlugin notificationsPlugin =
  FlutterLocalNotificationsPlugin();

  Future<void> initNotification() async {
    AndroidInitializationSettings initializationSettingsAndroid =
    const AndroidInitializationSettings('@mipmap/home');

    var initializationSettingsIOS = DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,

        onDidReceiveLocalNotification:
            (int id, String? title, String? body, String? payload) async {

        });

    var initializationSettings = InitializationSettings(
        android: initializationSettingsAndroid, iOS: initializationSettingsIOS);
    await notificationsPlugin.initialize(initializationSettings,
      onDidReceiveNotificationResponse:
          (NotificationResponse notificationResponse) {
            selectNotificationStream.add(notificationResponse.payload);
      },);
  }

  notificationDetails() {
    return const NotificationDetails(
        android: AndroidNotificationDetails('channelId', 'channelName',
          importance: Importance.max,
          priority: Priority.high,
          showProgress: true,
        ),
        iOS: DarwinNotificationDetails());
  }

  Future showNotification({int id = 0, String? title, String? body, String? payLoad}) async {
    if(Platform.isAndroid){
    return notificationsPlugin.show(id, title, body, await notificationDetails());
    }
  }
  void configureSelectNotificationSubject() {
    selectNotificationStream.stream.listen((String? payload) async {
      BuildContext? context=rootNavigatorKey.currentContext;
      context?.go('/MenuScreen/OrderScreen');
    });
  }
}
