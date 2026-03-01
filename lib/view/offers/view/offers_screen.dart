/* import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lokta/core/constant/app_colors.dart';
import 'package:lokta/core/constant/styles.dart';
import 'package:lokta/view/offers/controller/offers_controller.dart';

import '../../../core/class/status_request.dart';
import '../../auth/widget/custom_container_button/custom_container_button.dart';
import '../../widgets/loading/custom_loading.dart';

class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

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
          'اختر خطة الإعلان',
          style: Styles.style1.copyWith(color: AppColors.black),
        ),
      ),
      body: SafeArea(
        child: GetBuilder(
          init: OffersController(),
          builder: (controller) {
            return controller.statusRequest == StatusRequest.loading
                ? Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 140.w,
                    vertical: 25.h,
                  ),
                  child: customLoadingIndictor(),
                )
                : Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 10,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: controller.offers.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 15,
                                mainAxisSpacing: 15,
                                childAspectRatio: 1.2,
                              ),
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                controller.selectOffer.value =
                                    controller.offers[index].title;
                              },
                              child: Obx(() {
                                bool isSelected =
                                    controller.selectOffer.value ==
                                    controller.offers[index].title;
                                return Container(
                                  padding: EdgeInsets.all(15),
                                  decoration: BoxDecoration(
                                    color:
                                        isSelected
                                            ? Colors.blue[50]
                                            : Colors.white,
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color:
                                          isSelected
                                              ? Colors.purpleAccent
                                              : Colors.grey,
                                      width: isSelected ? 2 : 1,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        offset: Offset(4, 4),
                                        blurRadius: 6,
                                        spreadRadius: 1,
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        controller.offers[index].title,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        ' المدة : ${controller.offers[index].countMonth} شهر',
                                        style: TextStyle(
                                          color: Colors.red[700],
                                        ),
                                      ),
                                      SizedBox(height: 5),
                                      Text(
                                        '${controller.offers[index].price} ل.س',
                                        style: TextStyle(
                                          color:
                                              isSelected
                                                  ? Colors.blue
                                                  : Colors.black54,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            );
                          },
                        ),
                        SizedBox(height: 20.h),
                        Obx(
                          () =>
                              controller.selectOffer != 'عرض مجاني مؤقت'
                                  ? Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'اختر طريقة الدفع',
                                        style: Styles.style18bold,
                                      ),
                                      SizedBox(height: 20.h),
                                      ListView.builder(
                                        shrinkWrap: true,
                                        physics: NeverScrollableScrollPhysics(),
                                        itemCount: controller.payment.length,
                                        itemBuilder: (context, index) {
                                          return GestureDetector(
                                            onTap: () {
                                              controller.selectPayment.value =
                                                  controller
                                                      .payment[index]
                                                      .title;
                                              controller.checkPayment(index);
                                            },
                                            child: Obx(() {
                                              bool isSelected =
                                                  controller
                                                      .selectPayment
                                                      .value ==
                                                  controller
                                                      .payment[index]
                                                      .title;
                                              return AnimatedContainer(
                                                duration: Duration(
                                                  milliseconds: 300,
                                                ),
                                                margin: EdgeInsets.symmetric(
                                                  vertical: 8,
                                                ),
                                                padding: EdgeInsets.all(16),
                                                decoration: BoxDecoration(
                                                  color:
                                                      isSelected
                                                          ? Colors.purple[50]
                                                          : Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  border: Border.all(
                                                    color:
                                                        isSelected
                                                            ? Colors
                                                                .purpleAccent
                                                            : Colors
                                                                .grey
                                                                .shade300,
                                                    width: isSelected ? 2 : 1,
                                                  ),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.black
                                                          .withOpacity(0.05),
                                                      offset: Offset(3, 3),
                                                      blurRadius: 6,
                                                    ),
                                                  ],
                                                ),
                                                child: Stack(
                                                  children: [
                                                    (controller
                                                                .payment[index]
                                                                .image !=
                                                            null)
                                                        ? Positioned(
                                                          top: 0,
                                                          left: 0,
                                                          child: Image.network(
                                                            controller
                                                                .payment[index]
                                                                .image!,
                                                            width: 50.w,
                                                            height: 30.h,
                                                          ),
                                                        )
                                                        : SizedBox.shrink(),
                                                    Row(
                                                      children: [
                                                        Icon(
                                                          isSelected
                                                              ? Icons
                                                                  .radio_button_checked
                                                              : Icons
                                                                  .radio_button_off,
                                                          color:
                                                              isSelected
                                                                  ? Colors
                                                                      .purple
                                                                  : Colors.grey,
                                                        ),
                                                        SizedBox(width: 12),
                                                        Expanded(
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                controller
                                                                    .payment[index]
                                                                    .title,
                                                                style: TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontSize:
                                                                      16.sp,
                                                                  color:
                                                                      Colors
                                                                          .black,
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: 5.w,
                                                              ),
                                                              SizedBox(
                                                                height: 4,
                                                              ),
                                                              Text(
                                                                controller
                                                                    .payment[index]
                                                                    .description,
                                                                style: TextStyle(
                                                                  fontSize:
                                                                      14.sp,
                                                                  color:
                                                                      Colors
                                                                          .grey[700],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }),
                                          );
                                        },
                                      ),
                                    ],
                                  )
                                  : SizedBox.shrink(),
                        ),
                        SizedBox(height: 10.h),

                        CustomContainerButton(
                          borderColor: AppColors.primaryColorBold,
                          color: AppColors.primaryColorBold,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5),
                            child: Text(
                              'تأكيد انشاء المنتج',
                              style: Styles.style1.copyWith(
                                color: AppColors.whiteColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
          },
        ),
      ),
    );
  }
}
 */