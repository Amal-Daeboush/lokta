import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lokta/data/model/category_home_model.dart';
import '../../../core/constant/app_colors.dart';
import '../../../core/constant/styles.dart';
import 'sub_cat.dart';

class ColumnSubCat extends StatelessWidget {
  final CategoryHomeModel categoryModel;

  const ColumnSubCat({super.key, required this.categoryModel});

  @override
  Widget build(BuildContext context) {
    if (categoryModel.subCategory.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only( bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  categoryModel.name,
                  style: Styles.style1.copyWith(color: AppColors.black),
                ),
                // يمكنك تفعيل الزر لاحقاً
              ],
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: categoryModel.subCategory.map((subCat) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: SubCat(subCategoryModel: subCat),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
