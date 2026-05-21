import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../services/auth_service.dart';
import '../../routes/app_routes.dart';

class LoginController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  void login() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    if (username.length < 5) {
      Get.snackbar(
        'Login Gagal',
        'Username minimal 5 karakter',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (password == '123230165') {
      await AuthService.saveLogin(username);
      Get.offAllNamed(Routes.books);
    } else {
      Get.snackbar(
        'Login Gagal',
        'Password salah!',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
