import 'package:expense_tracker/controller/auth_controller.dart';
import 'package:get/get.dart';

Future<void> init() async {
  Get.lazyPut(() => AuthController());
}
