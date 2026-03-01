import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:lokta/core/class/crud.dart';
import 'package:lokta/core/class/status_request.dart';
import 'package:lokta/core/constant/api_links.dart';
import 'package:lokta/core/constant/app_colors.dart';
import 'package:lokta/data/model/my_product_model.dart';

class ShowMyProductsController extends GetxController {
  StatusRequest statusRequest = StatusRequest.loading;
  String message = '';
  List<MyProductModel> product = [];

  RxBool isDeleting = false.obs;

  @override
  void onInit() {
    getproducts();
    super.onInit();
  }

  Future<dynamic> getproducts() async {
    statusRequest = StatusRequest.loading;
    update();

    Crud crud = Crud();
    var response = await crud.getData(
      ApiLinks.getMyProduct,
      ApiLinks().getHeaderWithToken(),
    );

    response.fold(
      (failure) {
        if (failure == StatusRequest.offlineFailure) {
          statusRequest = StatusRequest.offlineFailure;
          message = 'تحقق من الاتصال بالانترنت';
          Get.snackbar('Error', message, snackPosition: SnackPosition.TOP);
        } else {
          statusRequest = StatusRequest.failure;
          message = 'حدث خطأ';
          Get.snackbar('Error', message, snackPosition: SnackPosition.TOP);
        }
        update();
      },
      (data) {
        if (data != null && data is List) {
          product =
              data.map((item) {
                return MyProductModel.fromJson(item);
              }).toList();
          statusRequest = StatusRequest.success;
        } else {
          statusRequest = StatusRequest.failure;
          message = 'حدث خطأ';
          product = [];
          Get.snackbar('خطأ', message, snackPosition: SnackPosition.TOP);
        }
        update();
      },
    );
  }

  // Delete product with dynamic loading indicator
  deleteProduct(String id) async {
    isDeleting.value = true;

    var response = await deleteModel({}, id);
    isDeleting.value = false;
    Get.back();
    if (response == StatusRequest.success) {
      
      Get.snackbar('نجاح', 'تم حذف المنتج');
      getproducts();
    } else {
      Get.snackbar('خطأ', response is String ? response : 'حدث خطأ');
    }
  }

  Future<dynamic> deleteModel(Map<String, dynamic> data, String id) async {
    var response = await Crud().deleteData(
      '${ApiLinks.addProduct}/$id',
      data,
      ApiLinks().getHeaderWithToken(),
    );

    return response.fold((l) => l, (r) => r);
  }

  void showDeleteDialog(String productId) {
    Get.dialog(
      Obx(() {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const Text("تأكيد الحذف", textAlign: TextAlign.center),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("هل أنت متأكد أنك تريد حذف هذا المنتج؟"),
              const SizedBox(height: 20),
              if (isDeleting.value) //
                const CircularProgressIndicator()
              else
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      onPressed: () {
                        deleteProduct(productId);
                      },
                      child: const Text(
                        "نعم",
                        style: TextStyle(color: AppColors.backgroundColor),
                      ),
                    ),
                    ElevatedButton(
                      onPressed:
                          () =>
                              Get.back(), // إغلاق الـ Dialog عند الضغط على إلغاء
                      child: const Text(
                        "إلغاء",
                        style: TextStyle(color: AppColors.red),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        );
      }),
      barrierDismissible: false,
    );
  }
}
