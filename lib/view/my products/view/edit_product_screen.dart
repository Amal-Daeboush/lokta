import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lokta/core/class/helper_functions.dart';
import 'package:lokta/core/class/status_request.dart';
import 'package:lokta/data/model/category_model.dart';

import 'package:lokta/data/model/my_product_model.dart' as model;

import 'package:lokta/view/auth/widget/custom_container_button/custom_container_button.dart';
import 'package:lokta/view/auth/widget/text_field/custom_text_form_field.dart';
import 'package:lokta/view/my%20products/controller/edit_product_controller.dart';
import 'package:lokta/view/my%20products/widgets/categories_drop_down.dart';
import 'package:lokta/view/my%20products/widgets/container_image.dart';
import 'package:lokta/view/my%20products/widgets/cuerrency_drop_down.dart';
import 'package:lokta/view/my%20products/widgets/custom_drop_down.dart'
    show CategoryDropDown;
import 'package:lokta/view/my%20products/widgets/drop_down_city.dart';
import 'package:lokta/view/my%20products/widgets/row_drop_down.dart';
import 'package:lokta/view/widgets/loading/custom_loading.dart';

import '../../../core/constant/app_colors.dart' show AppColors;
import '../../../core/constant/styles.dart';
import '../widgets/drop_down_brand.dart';

class EditProductScreen extends StatelessWidget {
  final model.MyProductModel myproduct;

  const EditProductScreen({super.key, required this.myproduct});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios, size: 20.sp),
        ),
        title: Text(
          ' تعديل المنتج',
          style: Styles.style1.copyWith(color: AppColors.black),
        ),
      ),
      body: GetBuilder(
        init: EditProductController(product: myproduct),
        builder: (controller) {
          return Stack(
            alignment: Alignment.topCenter,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 10,
                ),
                child: SingleChildScrollView(
                  child: Form(
                    key: controller.key,
                    child: Column(
                      children: [
                        RowDropDown(
                          title: 'المحافظة',
                          drop: DropDownCity(
                            selectedCity: controller.selectedCity,
                            onChanged: (value) {
                              controller.setSelectedCity(value);
                            },
                          ),
                        ),
                        SizedBox(height: 15.h),
                        RowDropDown(
                          title: 'الفئة',
                          drop: CategoriesDropDown(
                            categories: controller.categorieshome,
                            selectedCategory: controller.selectedCategoryHome,
                            onChanged: (value) {
                              controller.setSelectedCategoryHome(value);
                            },
                          ),
                        ),
                        SizedBox(height: 15.h),
                        RowDropDown(
                          title: ' الفئة الفرعية',
                          drop: CategoryDropDown(
                            categories: controller.subCat,
                            selectedCategory: controller.selectedCategory,
                            onChanged: (value) {
                              controller.setSelectedCategory(value);
                            },
                          ),
                        ),
                        /*    RowDropDown(
                          title: 'الفئة',
                          drop: CategoryDropDown(
                            categories: controller.categories, // جلبتهم من API
                            selectedCategory: controller.selectedCategory,
                            onChanged: (value) {
                              controller.setSelectedCategory(value);
                            },
                          ),
                        ), */
                        SizedBox(height: 15.h),
                        RowDropDown(
                          title: 'العلامة التجارية',
                          drop: DropDownBrand(
                            brands: controller.brands,
                            selectedBrand: controller.selectedBrand,
                            onChanged: (value) {
                              controller.setSelectedBrand(value);
                            },
                          ),
                        ),
                        SizedBox(height: 15.h),

                        CustomTextFormField(
                          controller: controller.name,
                          hintText: 'اسم المنتج',
                          obscureText: false,
                          isPassWord: false,
                        ),

                        SizedBox(height: 15.h),
                        CustomTextFormField(
                          controller: controller.price,
                          keyboardType: TextInputType.number,
                          hintText: 'السعر ',
                          obscureText: false,
                          isPassWord: false,
                        ),
                        SizedBox(height: 15.h),

                        RowDropDown(
                          title: 'العملة',
                          drop: CuerrencyDropDown(
                            selectedcuerrency: controller.selectedcurrency,
                            onChanged: (value) {
                              controller.setSelectedCurrency(value);
                            },
                          ),
                        ),
                        SizedBox(height: 15.h),
                        CustomTextFormField(
                          controller: controller.desc,
                          hintText: ' وصف المنتج',
                          obscureText: false,
                          isPassWord: false,
                          maxLength: 3,
                        ),
                        SizedBox(height: 15.h),
                        Text(
                          ' (سوف يتم حذف الصورة السابقة) ارفع صورة المنتج يجب رفع صورة واحدة على الاقل',
                          style: Styles.style18.copyWith(
                            fontWeight: FontWeight.w400,
                            color: AppColors.black,
                            fontSize: 13.sp,
                          ),
                        ),
                        SizedBox(height: 15.h),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            children: [
                              ContainerImage(
                                onDelete: () {},
                                onTap:
                                    () => controller.showImageSourceDialog(
                                      context: context,
                                      imageNumber: 1,
                                    ),
                                selectedImage1: controller.selectedImage1,
                              ),
                              SizedBox(width: 20.w),
                              ContainerImage(
                                onDelete: () {},
                                onTap:
                                    () => controller.showImageSourceDialog(
                                      context: context,
                                      imageNumber: 2,
                                    ),
                                selectedImage1: controller.selectedImage2,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 15.h),
                        CustomContainerButton(
                          onTap:
                              () => controller.EditProduct([
                                controller.selectedImage1,
                                controller.selectedImage2, // ممكن تكون null
                              ]),

                          borderColor: AppColors.primaryColorBold,
                          color: AppColors.primaryColorBold,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5),
                            child: Text(
                              'تعديل منتج',
                              style: Styles.style1.copyWith(
                                color: AppColors.whiteColor,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 20.w),
                      ],
                    ),
                  ),
                ),
              ),
              if (controller.statusRequest == StatusRequest.loading)
                const Card(
                  color: AppColors.primaryColorBold,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  elevation: 8,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 20,
                    ),
                    child: Text(
                      'يرجى الانتظار قليلاً حتى يتم جلب كل المعلومات...',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              if (controller.statusRequestEdit == StatusRequest.loading)
                const Card(
                  color: AppColors.primaryColorBold,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  elevation: 8,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 20,
                    ),
                    child: Text(
                      'يرجى الانتظار جار تعديل منتجك ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
