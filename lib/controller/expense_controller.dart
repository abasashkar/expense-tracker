import 'package:expense_tracker/models/expense_model.dart';

import 'package:get/get.dart';

class ExpenseController extends GetxController {
  RxList<ExpenseModel> expenses = <ExpenseModel>[].obs;

  List<ExpenseModel> get allexpenses => expenses;
}
