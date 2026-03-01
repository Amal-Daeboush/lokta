import 'package:flutter/material.dart';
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
      return const SizedBox.shrink(); // عنصر فارغ لا يأخذ مساحة
    }
    return 
       
    Column(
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
             /*  TextButton(
                onPressed: () {
                  Get.to(ShopScreen(subcategory: categoryModel));
                },
                child: Text(
                  'عرض جميع المنتجات',
                  style: Styles.style2.copyWith(
                    color: AppColors.primaryColorBold,
                    fontSize: 12.sp,
                  ),
                ),
              ) */
            ],
          ),
        ),
      LayoutBuilder(
  builder: (context, constraints) {
    final itemHeight = constraints.maxWidth * 0.3; // مثال، حسب التناسق اللي تبغاه

    return SizedBox(
      height: itemHeight,
      child: ListView.builder(
        itemCount: categoryModel.subCategory.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => SubCat(
          subCategoryModel: categoryModel.subCategory[index],
         // product: categoryModel.products[index],
        ),
      ),
    );
  },
)

      ],
    );
  }
}
