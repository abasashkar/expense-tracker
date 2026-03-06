import 'package:expense_tracker/auth/signin/sign_in.dart';
import 'package:expense_tracker/auth/signup/sign_up.dart';
import 'package:expense_tracker/screens/home/add_expenses.dart';
import 'package:expense_tracker/screens/home/home_screen.dart';
import 'package:get/get.dart';

class RoutesHelper {
  static const String initial = "/";
  static const String signup = "/signUp";
  static const String login = "/signIn";
  static const String homescreen = "/homeScreen";
  static const String addExpense = "/addExpense"; // Optional for later use

  static String getInitial() => initial;

  static List<GetPage> routes = [
    GetPage(
      name: initial,
      page: () => const SignIn(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: login,
      page: () => const SignIn(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: signup,
      page: () => const SignUp(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: homescreen,
      page: () => const HomeScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: addExpense,
      page: () => const AddExpense(),
      transition: Transition.fadeIn,
    ),
  ];
}
