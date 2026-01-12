import 'dart:async';
import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:get/get.dart';

import 'home.dart';
import 'notify.dart';

@pragma('vm:entry-point')
void onStart(ServiceInstance service) {
  DartPluginRegistrant.ensureInitialized();
  if (service is AndroidServiceInstance) {
    service.setForegroundNotificationInfo(
      title: "Background Service",
      content: "Service is running",
    );
  }
  service.on('stopService').listen((event) {
    service.stopSelf(); // ⛔ stops foreground service
  });
  Timer.periodic(const Duration(seconds: 5), (timer) {
    debugPrint("🔁 Background service running...");
  });
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Get.putAsync(() => NotificationService().init());

  await FlutterBackgroundService().configure(
    androidConfiguration: AndroidConfiguration(
      onStart: onStart,
      isForegroundMode: true,
      autoStart: false,
      notificationChannelId: 'bg_service',
      foregroundServiceNotificationId: 999,
      initialNotificationTitle: 'Background Service',
      initialNotificationContent: 'Service is running',
    ),
    iosConfiguration: IosConfiguration(
      onForeground: onStart,
      onBackground: (_) async => true,
    ),
  );
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: Homescreen(),
    );
  }
}
