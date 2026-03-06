import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/category_controller.dart';
import '../models/category_model.dart';

class CategoryDropdown extends StatelessWidget {
  final CategoryController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return DropdownButton<CategoryModel>(
        isExpanded: true,
        hint: const Text('Select Category'),
        value: controller.selectedCategory.value,
        onChanged: (CategoryModel? newValue) {
          if (newValue != null) controller.setCategory(newValue);
        },
        items: controller.allCategories.map((category) {
          return DropdownMenuItem<CategoryModel>(
            value: category,
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    // color: category.color,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Image.asset(category.icon.toString()),
                ),
                const SizedBox(width: 10),
                Text(category.name),
              ],
            ),
          );
        }).toList(),
      );
    });
  }
}
