import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lokta/core/class/status_request.dart';
import 'package:lokta/view/my%20products/controller/show_my_products_controller.dart';
import 'package:lokta/view/my%20products/view/add_product_screen.dart';
import 'package:lokta/view/my%20products/view/edit_product_screen.dart';
import 'package:lokta/view/my%20products/widgets/my_product_card.dart';
import 'package:lokta/view/widgets/loading/custom_loading.dart';

import '../../../core/constant/app_colors.dart';
import '../../../core/constant/styles.dart';

class ShowMyProducts extends StatelessWidget {
  final ShowMyProductsController controller = Get.put(ShowMyProductsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     /*  floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: AppColors.primaryColorBold,
        child: const Icon(Icons.add, color: AppColors.whiteColor),
        onPressed: () {
          Get.to(const AddProductScreen());
        },
      ), */
      appBar: AppBar(
        title: Text(
          ' منتجاتي',
          style: Styles.style6.copyWith(color: AppColors.black),
        ),
      ),
      body: GetBuilder<ShowMyProductsController>(
       
        builder: (controller) {
          if (controller.statusRequest == StatusRequest.loading) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 140.w, vertical: 25.h),
              child: customLoadingIndictor(),
            );
          }
          // حالة الخطأ
          if (controller.statusRequest != StatusRequest.success) {
            return Center(
              child: Text(
                controller.message,
                style: Styles.style2.copyWith(color: AppColors.greyColor),
              ),
            );
          }
          if (controller.product.isEmpty) {
            return Center(
              child: Text(
                'لا يوجد منتجات اضف منتج  ',
                style: Styles.style18.copyWith(color: AppColors.greyColor),
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.all(15),
            child: ListView.separated(
              itemBuilder:
                  (context, index) => MyProductCard(
                    product: controller.product[index],
                    edit: () => Get.to(EditProductScreen(myproduct: controller.product[index])),
                    delete:
                        () => controller.showDeleteDialog(
                          controller.product[index].id.toString(),
                        ),
                  ),
              separatorBuilder: (context, index) => SizedBox(height: 10.h),
              itemCount: controller.product.length,
            ),
          );
        },
      ),
    );
  }
}
