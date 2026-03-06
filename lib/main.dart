import 'package:expense_tracker/Details/balance_details.dart';
import 'package:expense_tracker/auth/signin/sign_in.dart';
import 'package:expense_tracker/auth/signup/sign_up.dart';
import 'package:expense_tracker/controller/auth_controller.dart';
import 'package:expense_tracker/controller/category_controller.dart';
import 'package:expense_tracker/controller/expense_controller.dart';
import 'package:expense_tracker/firebase_options.dart';
import 'package:expense_tracker/routes/routes_helper.dart';
import 'package:expense_tracker/screens/home/home_screen.dart';
import 'package:expense_tracker/userprofile/user_profile.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  Get.put(AuthController());
  Get.put(CategoryController());
  Get.put(ExpenseController());
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Expense Tracker",
      theme: ThemeData(
          colorScheme: ColorScheme.light(
              surface: Colors.grey.shade100,
              onSurface: Colors.black,
              primary: const Color(0xFFE00B2E7),
              secondary: const Color(0xFFE064F7),
              tertiary: const Color(0XFFFF8D6C),
              outline: Colors.grey.shade400)),
      home: ProfileScreen(),
      // initialRoute: RoutesHelper.initial,
      // getPages: RoutesHelper.routes,
    );
  }
}
