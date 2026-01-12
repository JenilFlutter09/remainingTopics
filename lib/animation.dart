import 'package:get/get.dart';
import 'package:flutter/material.dart';
class AnimationControllerX extends GetxController {
  RxBool isExpanded = false.obs;

  void toggle() {
    isExpanded.value = !isExpanded.value;
  }
}
class SimpleAnimationGetX extends StatelessWidget {
  SimpleAnimationGetX({super.key});

  final AnimationControllerX controller =
  Get.put(AnimationControllerX());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AnimatedContainer (GetX)")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Obx(() => AnimatedContainer(
              duration: const Duration(seconds: 1),
              curve: Curves.elasticOut,

              width: controller.isExpanded.value ? 200 : 100,
              height: controller.isExpanded.value ? 200 : 100,

              decoration: BoxDecoration(
                color: controller.isExpanded.value
                    ? Colors.blue
                    : Colors.red,
                borderRadius: BorderRadius.circular(
                  controller.isExpanded.value ? 100 : 10,
                ),
              ),
            )),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: controller.toggle,
              child: const Text("Animate"),
            ),
          ],
        ),
      ),
    );
  }
}
