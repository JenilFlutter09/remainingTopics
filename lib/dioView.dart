import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'dio.dart';


class UserController extends GetxController {
  final ApiService apiService = ApiService();

  RxBool isLoading = true.obs;
  RxList<User> users = <User>[].obs;

  @override
  void onInit() {
    fetchUsers();
    super.onInit();
  }

  void fetchUsers() async {
    try {
      isLoading(true);
      users.value = await apiService.fetchUsers();
    } finally {
      isLoading(false);
    }
  }
}


class UserScreen extends StatelessWidget {
  UserScreen({super.key});

  final UserController controller = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dio Example")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          itemCount: controller.users.length,
          itemBuilder: (context, index) {
            final user = controller.users[index];
            return ListTile(
              title: Text(user.name),
              subtitle: Text(user.email),
            );
          },
        );
      }),
    );
  }
}
