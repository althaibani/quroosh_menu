import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'dart:io' show Platform;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:workmanager/workmanager.dart';


FlutterLocalNotificationsPlugin   flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
const rescheduledTaskKey = "be.tramckrijte.workmanagerExample.rescheduledTask";
const failedTaskKey = "be.tramckrijte.workmanagerExample.failedTask";
@pragma('vm:entry-point') // Mandatory if the App is obfuscated or using Flutter 3.1+
void callbackDispatcher() async {
  var initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/home');

  var initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
  );
  WidgetsFlutterBinding.ensureInitialized();

  flutterLocalNotificationsPlugin.initialize(
    initializationSettings,
  );
  WidgetsFlutterBinding.ensureInitialized();
  Workmanager().executeTask((task, inputData) async {

    final prefs = await SharedPreferences.getInstance();

    switch (task) {
      case rescheduledTaskKey:
        final bool? value = prefs.getBool('Sync');
        bool? PosNotification = prefs.getBool('PosNotification');
        if(value!) {
          PosNotification??=false;
          print("$PosNotification PosNotification");
          AppDataController appDataController=AppDataController(sharedPreferences: prefs);
          PostApiController post=PostApiController();
          UpdateDataController update=UpdateDataController();
         // await post.postDataAllToApi(appDataController);
//          await update.updateSynchronizationData(appDataController);
          await appDataController.loginUser(appDataController.appData.userId);
          if(!PosNotification) {
            await showNotification('لقد تمت مزامنة مبيعاتك الى النظام وتحديث بيانات التطبيق',"مرحبا ${appDataController.appData.firstName}",);
          }
        }
        break;
      case failedTaskKey:
        String sa=prefs.getString("effectiveEndDate").toString();
        if(sa !="null") {
          DateTime efectiveEndDate = DateTime.parse(sa);
          int daysEndDate = efectiveEndDate.difference(DateTime.now()).inDays;
          if(daysEndDate>0 && daysEndDate<7){
            await showNotification(
                "اوشكت صلاحية اشتراكك في التطبيق على الانتهاء. للاستمرار في استخدام التطبيق، يجب تجديد اشتراكك.",
                "$daysEndDateالايام المتبقية للاشتراك ");
          }
        }
        break;
    }
    return true;

  }
);

}

showNotification(fs,first_name) async {
  print("hhhhhhhhhhhhhhhhhhhhhhhhhh");
  AndroidNotificationDetails androidPlatformChannelSpecifics =
  AndroidNotificationDetails(
    '0',
    'Arkan Pos',
    channelDescription:"Arkan Pos Notification",
    importance: Importance.max,
    priority: Priority.high,
    playSound: true,
    enableVibration: true,
    largeIcon: DrawableResourceAndroidBitmap('@mipmap/home'),
  );
  var platformChannelSpecifics = NotificationDetails(
    android: androidPlatformChannelSpecifics,
  );
  await flutterLocalNotificationsPlugin.show(
    0,
    first_name,
    fs,
    platformChannelSpecifics,
  );
  print("nnnnnnnnnnnnnnnnnnnnnnnnnnnn");
}

Future<void> openWebURL() async {
  const url = 'https://cpe-soft.com/';
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}
