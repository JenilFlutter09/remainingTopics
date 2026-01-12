import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
class Backgroundservices extends StatelessWidget {
  const Backgroundservices({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Background Service")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                FlutterBackgroundService().startService();
              },
              child: const Text("Start Service"),
            ),
            ElevatedButton(
              onPressed: () {
                FlutterBackgroundService().invoke("stopService");
              },
              child: const Text("Stop Service"),
            ),
          ],
        ),
      ),
    );
  }
}
