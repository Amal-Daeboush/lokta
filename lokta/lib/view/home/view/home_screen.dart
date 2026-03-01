import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lokta/core/class/helper_functions.dart';
import 'package:lokta/core/class/status_request.dart';
import 'package:lokta/core/constant/app_colors.dart';
import 'package:lokta/view/home/controller/home_controller.dart';
import 'package:lokta/view/my%20products/controller/add_product_controller.dart';
import 'package:lokta/view/my%20products/view/add_product_screen.dart';
import 'package:lokta/view/widgets/loading/custom_loading.dart';
import '../../../core/constant/styles.dart';
import '../../widgets/field search/custom_field_search.dart';
import '../widgets/column_sub_cat.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
  
    return SafeArea(
      child: Scaffold(
        body: GetBuilder<HomeController>(
          init: HomeController(),
          builder: (controller) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: AppColors.primaryLinearGradiant,
                    ),
                    width: HelperFunctions.screenWidth(),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 20,
                      ),
                      child: Column(
                        children: [
                          Text(
                            'اشترِ وبيع أي شيء – بسرعة وسهولة وأمان',
                            textAlign: TextAlign.center,
                            style: Styles.style2.copyWith(
                              color: AppColors.whiteColor,
                            ),
                          ),
                          SizedBox(height: 20.h),
                          Row(
                            children: [
                              Flexible(
                                flex: 2,
                                child: Text(
                                  'اعرض منتجك في أسواقنا الآن ',
                                  style: Styles.style3.copyWith(
                                    color: AppColors.whiteColor,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  softWrap: true,
                                  overflow:
                                      TextOverflow
                                          .visible, 
                                ),
                              ),

                              SizedBox(width: 10.w),
                              Expanded(
                                child: GestureDetector(
                                  onTap: ()=>Get.to(AddProductScreen()),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      color: AppColors.whiteColor,
                                      boxShadow: [AppColors.greyShadow2,AppColors.greyShadow3]
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(4),
                                      child: Center(
                                        child: Text(
                                          "اضف منتجك",
                                          style: Styles.style4.copyWith(
                                            color: AppColors.primaryColorBold,
                                            fontWeight: FontWeight.w500
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20.h),
                          Text(
                            'ابحث عن عروض رائعة على السيارات والعقارات والإلكترونيات والمزيد',
                            textAlign: TextAlign.center,
                            style: Styles.style4.copyWith(
                              color: AppColors.whiteColor,
                            ),
                          ),
                          SizedBox(height: 10.h),

                          CustomFieldSearch(
                            controller: controller.searchController,
                            isorderScreen: false,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Center(
                    child: Text(
                      'تسوق جميع الاقسام',
                      style: Styles.style3.copyWith(color: AppColors.black),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  controller.statusRequest == StatusRequest.loading
                      ? Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 130.w,
                            vertical: 15.h,
                          ),
                          child: customLoadingIndictor(),
                        ),
                      )
                      : controller.statusRequest == StatusRequest.failure
                      ? Center(
                        child: Text(
                          controller.message,
                          style: Styles.style3.copyWith(color: Colors.red),
                        ),
                      )
                      : controller.statusRequest == StatusRequest.offlineFailure
                      ? Center(
                        child: Text(
                          controller.message,
                          style: Styles.style3.copyWith(color: Colors.red),
                        ),
                      )
                      : controller.filteredCategories.isEmpty
                      ? Center(
                        child: Text(
                          'لا يوجد نتائج',
                          style: Styles.style2.copyWith(color: Colors.red),
                        ),
                      )
                      : ListView.builder(
                        shrinkWrap: true,
                        itemCount: controller.filteredCategories.length,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          // Here we pass each category and its filtered products
                          return ColumnSubCat(
                            categoryModel: controller.filteredCategories[index],
                          );
                        },
                      ),
                  SizedBox(height: 20.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

   /*    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Best Saller',
                            style:
                                Styles.style3.copyWith(color: AppColors.black),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              'Browse All Product',
                              style: Styles.style3.copyWith(
                                color: AppColors.primaryColorBold,
                                fontSize: 10,
                              ),
                            ),
                          )
                        ],
                      ),
                    ), */
                    /*   SizedBox(
                      height: 170,
                      child: ListView.builder(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) =>const Padding(
                          padding:  EdgeInsets.only(left: 8),
                          child:CustomCardProduct()
                        ),
                      ),
                    ), */