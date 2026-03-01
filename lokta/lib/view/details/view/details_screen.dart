import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lokta/core/class/helper_functions.dart';
import 'package:lokta/core/class/status_request.dart';
import 'package:lokta/core/constant/app_colors.dart';
import 'package:lokta/core/constant/const_data.dart';
import 'package:lokta/core/constant/styles.dart';
import 'package:lokta/data/model/product_model.dart';
import 'package:lokta/view/chat/view/your_chat_screen.dart';
import 'package:lokta/view/details/controller/details_controller.dart';
import 'package:lokta/view/widgets/loading/custom_loading.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class DetailsScreen extends StatelessWidget {
  final ProductModel product;
  const DetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: const Icon(Icons.arrow_back_ios, size: 20),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 40),
        child: GetBuilder(
          init: DetailsController(ownerId: product.ownerId),
          builder: (controller) {
            return SingleChildScrollView(
              child:
                  controller.statusRequest == StatusRequest.loading
                      ? Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 150,
                          vertical: 50,
                        ),
                        child: customLoadingIndictor(),
                      )
                      : controller.statusRequest == StatusRequest.failure
                      ? Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 120,
                          vertical: 40,
                        ),
                        child: Text(controller.message, style: Styles.style3),
                      )
                      : SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              child: SizedBox(
                                height: 300.h,
                                child: PageView.builder(
                                  onPageChanged: (index) {
                                    controller.setActiveIndex(index);
                                  },
                                  itemCount: product.images.length,
                                  itemBuilder:
                                      (context, index) => Center(
                                        child: Image.network(
                                          '${product.images[index]}',
                                          height: 300.h,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                ),
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Center(
                              child: AnimatedSmoothIndicator(
                                activeIndex: controller.activeIndex,
                                count: product.images.length,
                                effect: SwapEffect(
                                  dotHeight: 10,
                                  dotWidth: 10,
                                  dotColor: AppColors.primaryColorWithOpacity,
                                  activeDotColor: AppColors.primaryColorBold,
                                ),
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              product.title,
                              style: Styles.style3.copyWith(
                                color: AppColors.black,
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              product.description,
                              style: Styles.style6.copyWith(
                                color: AppColors.greyColor,
                              ),
                            ),
                            SizedBox(height: 50.h),
                            Row(
                              children: [
                                Text(
                                  '${product.price} \$',
                                  style: Styles.style3.copyWith(
                                    color: AppColors.primaryColorBold,
                                  ),
                                ),
                                SizedBox(width: 35.w),
                                ConstData.userid == controller.ownerId.toString()
                                    ?const SizedBox()
                                    : Expanded(
                                      child: InkWell(
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        splashColor: Colors.transparent,
                                        onTap:
                                            () => Get.to(
                                              YourChatScreen(
                                                senderName:
                                                    controller
                                                        .possibleChatUserModel!
                                                        .name,
                                                id: controller.ownerId,
                                              ),
                                            ),
                                        child: Container(
                                          width: HelperFunctions.screenWidth(),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10.r,
                                            ),
                                            color: AppColors.primaryColorBold,
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 15,
                                              vertical: 10,
                                            ),
                                            child: Center(
                                              child: Text(
                                                'محادثة البائع',
                                                style: Styles.style1.copyWith(
                                                  color: AppColors.whiteColor,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                              ],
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
