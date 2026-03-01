import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:lokta/data/model/category_home_model.dart';

import 'package:lokta/view/shop/view/shop_screen.dart';
import '../../../core/constant/app_colors.dart';
import '../../../core/constant/styles.dart';

class SubCat extends StatelessWidget {
final SubCategory subCategoryModel;
 // final CategoryHomeModel categoryHomeModel;

  const SubCat({
    super.key,
    required this.subCategoryModel,
  //  required this.categoryHomeModel,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;

    // حجم الدائرة يتغير حسب الجهاز
    final double avatarRadius = isTablet ? 60.r : 40.r;
    final double fontSize = isTablet ? 14.sp : 12.sp;

    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: InkWell(
      onTap: () => Get.to(ShopScreen(subcategory: subCategoryModel)),
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
        child: SizedBox(
        //  width: isTablet ? 120 : 90,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: avatarRadius,
                backgroundImage: CachedNetworkImageProvider(
                  '${subCategoryModel.image}',
                ),
                backgroundColor: const Color.fromARGB(52, 44, 44, 44),
              ),

              SizedBox(height: 8.h),
              Text(
                subCategoryModel.title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Styles.style4.copyWith(
                  color: AppColors.black2,
                  fontSize: fontSize,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
