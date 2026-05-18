import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  void login(String username, String password) async {
    if (username == 'admin' && password == 'admin123') { // Logika Hardcoded
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      
      Get.snackbar('Success', 'Login Success!',
          backgroundColor: Colors.green, colorText: Colors.white, snackPosition: SnackPosition.TOP);
      Get.offAllNamed('/characters');
    } else {
      Get.snackbar('Failed', 'Username atau Password salah!',
          backgroundColor: Colors.red, colorText: Colors.white, snackPosition: SnackPosition.TOP);
    }
  }

  void logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLoggedIn');
    
    Get.snackbar('Success', 'Logout Success!',
        backgroundColor: Colors.green, colorText: Colors.white, snackPosition: SnackPosition.TOP);
    Get.offAllNamed('/login');
  }
}