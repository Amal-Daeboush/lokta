import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lokta/core/class/status_request.dart';
import 'package:lokta/core/constant/app_colors.dart';
import 'package:lokta/core/constant/app_image_asset.dart';
import 'package:lokta/data/model/category_home_model.dart';
import 'package:lokta/view/details/view/details_screen.dart';
import 'package:lokta/view/shop/controller/shop_controller.dart';
import 'package:lokta/view/widgets/loading/custom_loading.dart';
import '../../../core/constant/styles.dart';
import '../../widgets/card produt/custom_card_product.dart';

class ShopScreen extends StatelessWidget {
  final SubCategory subcategory;
  const ShopScreen({super.key, required this.subcategory});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final orientation = MediaQuery.of(context).orientation;

    int crossAxisCount;
    if (size.width > 900) {
      crossAxisCount = orientation == Orientation.landscape ? 5 : 4;
    } else if (size.width > 600) {
      crossAxisCount = orientation == Orientation.landscape ? 4 : 3;
    } else {
      crossAxisCount = orientation == Orientation.landscape ? 3 : 2;
    }
    final totalHorizontalSpacing = 10 * (crossAxisCount - 1) + 16;
    final cardWidth = (size.width - totalHorizontalSpacing) / crossAxisCount;
    final cardHeight = cardWidth * 1.2;
    final childAspectRatio = cardWidth / cardHeight;

    return Scaffold(
      body: SafeArea(
        child: GetBuilder<ShopController>(
          init: ShopController(id: subcategory.id),
          builder: (controller) {
          

            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Container(
                    height: 250.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image:
                            subcategory.image.isEmpty
                                ? AssetImage(AppImageAsset.back_ground1)
                                    as ImageProvider
                                : NetworkImage('${subcategory.image}'),
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: IconButton(
                        onPressed: Get.back,
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: AppColors.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ),
                // ——— عنوان القسم
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    child: Center(
                      child: Text(
                        subcategory.title,
                        style: Styles.style3.copyWith(color: AppColors.black),
                      ),
                    ),
                  ),
                ),
                controller.statusRequest == StatusRequest.loading
                    ? SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 130.w,
                            vertical: 15.h,
                          ),
                          child: customLoadingIndictor(),
                        ),
                      ),
                    )
                    : controller.statusRequest == StatusRequest.failure
                    ? SliverToBoxAdapter(
                      child: Center(
                        child: Text(
                          controller.message,
                          style: Styles.style3.copyWith(color: Colors.red),
                        ),
                      ),
                    )
                    : controller.statusRequest == StatusRequest.offlineFailure
                    ? SliverToBoxAdapter(
                      child: Center(
                        child: Text(
                          controller.message,
                          style: Styles.style3.copyWith(color: Colors.red),
                        ),
                      ),
                    )
                    : controller.product.isEmpty
                    ? SliverToBoxAdapter(
                      child: Center(
                        child: Text(
                          'لا يوجد منتجات هنا',
                          style: Styles.style2.copyWith(color: Colors.red),
                        ),
                      ),
                    )
                    : SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      sliver: SliverGrid(
                        delegate: SliverChildBuilderDelegate(
                          (ctx, i) => CustomCardProduct(
                            product: controller.product[i],
                            onTap:
                                () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder:
                                        (_) => DetailsScreen(
                                          product: controller.product[i],
                                        ),
                                  ),
                                ),
                          ),
                          childCount: controller.product.length,
                        ),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: childAspectRatio,
                        ),
                      ),
                    ),

                // ——— مسافة تحتية
                SliverToBoxAdapter(child: SizedBox(height: 20.h)),
              ],
            );
          },
        ),
      ),
    );
  }
}
