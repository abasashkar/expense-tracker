import 'package:expense_tracker/controller/category_controller.dart';
import 'package:expense_tracker/controller/expense_controller.dart';
import 'package:expense_tracker/models/expense_model.dart';
import 'package:expense_tracker/widgets/category_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class AddExpense extends StatefulWidget {
  const AddExpense({super.key});

  @override
  State<AddExpense> createState() => _AddExpenseState();
}

class _AddExpenseState extends State<AddExpense> {
  String? selectedCategory;
  final TextEditingController amountController = TextEditingController();
  final categoryController = Get.find<CategoryController>();
  final expenseController = Get.find<ExpenseController>();

  @override
  Widget build(BuildContext context) {
    // final theme = Theme.of(context);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF2F3F7),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            'Add Expense',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 16),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 15,
                        offset: const Offset(0, 10),
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Enter Amount',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: amountController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: '0.00',
                          fillColor: Colors.grey.shade100,
                          filled: true,
                          prefixIcon:
                              const Icon(FontAwesomeIcons.dollarSign, size: 17),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 18),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 15,
                        offset: const Offset(0, 10),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Select Category',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 10),
                      CategoryDropdown(),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    icon: const Icon(Icons.save),
                    label: const Text(
                      'Save Expense',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    onPressed: () {
                      final selected =
                          categoryController.selectedCategory.value;
                      final amountText = amountController.text.trim();

                      if (amountText.isEmpty || selected == null) {
                        Get.snackbar('Error', "Please fill in all fields",
                            backgroundColor: Colors.redAccent.withOpacity(0.8),
                            colorText: Colors.white);
                        return;
                      }

                      // Create and add expense
                      final newExpense = ExpenseModel(
                        name: selected.name,
                        icon: Image.asset(selected.icon.toString()),
                        color: selected.color.toString(),
                        amount: "₹${amountText}",
                        date: DateTime.now().toString().split(' ')[0],
                      );

                      expenseController.expenses.add(newExpense);

                      Get.snackbar(
                        'Saved',
                        'Expense saved under ${selected.name}',
                        backgroundColor: Colors.green.withOpacity(0.85),
                        colorText: Colors.white,
                        snackPosition: SnackPosition.BOTTOM,
                      );

                      // Clear input
                      amountController.clear();
                      categoryController.selectedCategory.value = null;

                      // Go back if needed
                      Get.back(); // Or keep user on the same page
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
