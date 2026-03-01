import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lokta/core/constant/api_links.dart';
import 'package:lokta/data/model/category_home_model.dart';
import '../../../core/class/crud.dart';
import '../../../core/class/status_request.dart';

class HomeController extends GetxController {
  TextEditingController searchController = TextEditingController();
  bool isSearchActive = false;
  StatusRequest statusRequest = StatusRequest.loading;
  String message = '';

  List<CategoryHomeModel> filteredCategories = [];
  List<CategoryHomeModel> categoriesHome = [];
  @override
  void onInit() {
   /*  searchController.addListener(() {
      filterCategories();
    }); */
    getCategories();
    super.onInit();
  }

  Future<dynamic> getCategories() async {
    statusRequest = StatusRequest.loading;
    update();

    Crud crud = Crud();
    var response = await crud.getData(
      ApiLinks.categoryhome,
      ApiLinks().getHeader(),
    );

    response.fold(
      (failure) {
        if (failure == StatusRequest.offlineFailure) {
          statusRequest = StatusRequest.offlineFailure;
          message = 'تحقق من الاتصال بالانترنت';
          Get.snackbar(
            'Error',
            message,
            snackPosition: SnackPosition.TOP,
          ); // عرض رسالة الخطأ
        } else {
          statusRequest = StatusRequest.failure;
          message = 'حدث خطأ';
          Get.snackbar(
            'Error',
            message,
            snackPosition: SnackPosition.TOP,
          ); // عرض رسالة الخطأ
        }
        update();
      },
      (data) {
        if (data != null && data is List) {
          categoriesHome =
              data.map((item) {
                return CategoryHomeModel.fromJson(item);
              }).toList();
          filteredCategories =List.from(categoriesHome) ; 
          statusRequest = StatusRequest.success;
        } else {
          statusRequest = StatusRequest.failure;
          message = 'حدث خطأ';
          categoriesHome = [];
          filteredCategories = [];
          Get.snackbar(
            'خطأ',
            message,
            snackPosition: SnackPosition.BOTTOM,
          ); // عرض رسالة الخطأ
        }
        update();
      },
    );
  }

  void filterCategories(String query) {
    //String query = searchController.text.toLowerCase();
    if (query.isEmpty) {
      filteredCategories = categoriesHome; // No filter when the query is empty
    } else {
      filteredCategories =
          categoriesHome.where((category) {
            // Check if the category title matches
            bool categoryMatches = category.name.toLowerCase().contains(query);

            // Check if any product title matches
            bool productMatches = category.subCategory.any(
              (product) => product.title.toLowerCase().contains(query),
            );

            // Return true if either the category title or any product title matches
            return categoryMatches || productMatches;
          }).toList();
    }
    update();
  }
}
