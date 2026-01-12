import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';

class NotificationService extends GetxService {

  final FlutterLocalNotificationsPlugin _local =
  FlutterLocalNotificationsPlugin();

  Future<NotificationService> init() async {

    await _initLocalNotification();
    await requestNotificationPermission(); 
    await createBackgroundServiceChannel();
    return this;
  }
  Future<void> requestNotificationPermission() async {
    final androidPlugin =
    _local.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    await androidPlugin?.requestNotificationsPermission();
  }



  /// 📲 Local notification setup
  Future<void> _initLocalNotification() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings();

    await _local.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );
  }

  Future<void> createBackgroundServiceChannel() async {
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'bg_service', // MUST MATCH
      'Background Service',
      description: 'Foreground service notification',
      importance: Importance.low, // 🔴 MUST be LOW

    );

    await _local
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }




  /// 🧭 Navigation via GetX
  void _handleNavigation(String? route) {
    if (route != null) {
      Get.toNamed(route);
    }
  }


}


