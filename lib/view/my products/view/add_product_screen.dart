import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lokta/core/class/status_request.dart';
import 'package:lokta/core/constant/app_colors.dart';
import 'package:lokta/core/constant/styles.dart';
import 'package:lokta/view/auth/widget/custom_container_button/custom_container_button.dart';
import 'package:lokta/view/auth/widget/text_field/custom_text_form_field.dart';
import 'package:lokta/view/my%20products/controller/add_product_controller.dart';
import 'package:lokta/view/my%20products/widgets/categories_drop_down.dart';
import 'package:lokta/view/my%20products/widgets/container_image.dart';
import 'package:lokta/view/my%20products/widgets/cuerrency_drop_down.dart';
import 'package:lokta/view/my%20products/widgets/custom_drop_down.dart';
import 'package:lokta/view/my%20products/widgets/drop_down_brand.dart';
import 'package:lokta/view/my%20products/widgets/drop_down_city.dart';
import 'package:lokta/view/my%20products/widgets/offer_card.dart';
import 'package:lokta/view/my%20products/widgets/payment_card.dart';
import 'package:lokta/view/my%20products/widgets/row_drop_down.dart';

class AddProductScreen extends StatelessWidget {
  const AddProductScreen({super.key});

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
          '  اضافة منتج',
          style: Styles.style1.copyWith(color: AppColors.black),
        ),
      ),
      body: SafeArea(
        child: GetBuilder(
          init: AddProductController(),
          builder: (controller) {
            return Stack(
              alignment: Alignment.topCenter,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: SingleChildScrollView(
                    child: Form(
                      key: controller.key,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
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
                            'ارفع صورة المنتج يجب رفع صورة واحدة على الاقل',
                            style: Styles.style18.copyWith(
                              fontWeight: FontWeight.w400,
                              color: AppColors.black,
                              fontSize: 13.sp,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          SizedBox(
                            height: 100.h,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              itemCount: 12,
                              separatorBuilder: (context, index) => SizedBox(width: 15.w),
                              itemBuilder: (context, index) {
                                return ContainerImage(
                                  onTap: () => controller.showImageSourceDialog(
                                    context: context,
                                    imageNumber: index,
                                  ),
                                  selectedImage1: controller.selectedImage[index],
                                  onDelete: () {
                                    controller.selectedImage[index] = null;
                                    controller.update();
                                  },
                                );
                              },
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Text(
                            'اختيار خطة ',
                            style: Styles.style18.copyWith(
                              fontWeight: FontWeight.w400,
                              fontSize: 15.sp,
                              color: AppColors.black,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: controller.offers.length,
                            gridDelegate:
                                SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: 150.sp,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                  childAspectRatio: 0.8,
                                ),
                            itemBuilder: (context, index) {
                              final offer = controller.offers[index];
                              return OfferCard(
                                price: offer.price,
                                time: offer.countMonth.toString(),
                                title: offer.title,
                                isSelected: controller.selectoffer == offer,
                                onTap: () => controller.setSelectedOffer(offer),
                              );
                            },
                          ),
                          SizedBox(height: 15.h),
                          if (controller.selectoffer?.price != '0.00')
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'اختر طريقة الدفع',
                                  style: Styles.style18.copyWith(
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.black,
                                    fontSize: 15.sp,
                                  ),
                                ),
                                SizedBox(height: 15.h),
                                ListView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: controller.payment.length,
                                  itemBuilder: (context, index) {
                                    final payment = controller.payment[index];
                                    return PaymentCard(
                                      desc: payment.description,
                                      title: payment.title,
                                      image: payment.image,
                                      isSelected:
                                          controller.selectpayment == payment,
                                      onTap: () {
                                        controller.setSelectedPayment(payment);
                                        controller.checkPayment(index);
                                      },
                                    );
                                  },
                                ),
                              ],
                            ),

                          CustomContainerButton(
                            onTap: controller.postProduct,

                            borderColor: AppColors.primaryColorBold,
                            color: AppColors.primaryColorBold,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              child: Text(
                                ' اضافة منتج',
                                style: Styles.style1.copyWith(
                                  color: AppColors.whiteColor,
                                ),
                              ),
                            ),
                          ),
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
                if (controller.statusRequestAddProduct == StatusRequest.loading)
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
                        'يرجى الانتظار جار رفع منتجك ',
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
      ),
    );
  }
}
