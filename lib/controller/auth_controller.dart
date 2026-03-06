import 'package:expense_tracker/routes/routes_helper.dart';
import 'package:expense_tracker/services/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  static AuthController get to => Get.find();
  final AuthServices _authServices = AuthServices();
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();

  Future<void> login() async {
    try {
      await _authServices.signIn(emailcontroller.text, passwordcontroller.text);
      Get.offAllNamed(RoutesHelper.homescreen);
    } catch (e) {
      Get.snackbar("Login failed", e.toString());
    }
  }

  Future<void> signup() async {
    try {
      await _authServices.signUp(emailcontroller.text, passwordcontroller.text);
      Get.offAllNamed(RoutesHelper.homescreen);
    } catch (e) {
      Get.snackbar("Signup failed", e.toString());
    }
  }

  void logout() async {
    await _authServices.signOut();
    Get.offAllNamed(RoutesHelper
        .login); //change here after setting up the route navigate to login screen
  }
}
