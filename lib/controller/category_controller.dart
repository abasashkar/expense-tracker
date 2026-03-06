import 'package:get/get.dart';
import '../models/category_model.dart';
import '../data/category_data.dart';

class CategoryController extends GetxController {
  var selectedCategory = Rx<CategoryModel?>(null);

  void setCategory(CategoryModel category) {
    selectedCategory.value = category;
  }

  List<CategoryModel> get allCategories => categoryList;
}
