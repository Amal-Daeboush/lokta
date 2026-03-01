import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:lokta/data/model/product_model.dart';
import '../../../core/constant/app_colors.dart';
import '../../../core/constant/styles.dart';


class CustomCardProduct extends StatelessWidget {
  final void Function() onTap;
  final ProductModel product;
  const CustomCardProduct({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      // خذ 60% من ارتفاع البطاقة للصورة
      final imageHeight = constraints.maxHeight * 0.6;
      return InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.greyColor2),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1) الصورة مربعة تأخذ imageHeight
              SizedBox(
                height: imageHeight,
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: CachedNetworkImage(
                    imageUrl: '${product.images.first}',
                    fit: BoxFit.cover,
                    placeholder: (c, u) => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    errorWidget: (c, u, e) => const Icon(Icons.error),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // 2) عنوان المنتج: يسمح له بالتفاف أكثر من سطر
              Flexible(
                child: Text(
                  product.title,
                  style: Styles.style1,
                  maxLines: 3, // زوّد العدد حسب الحاجة
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              const SizedBox(height: 4),

              // 3) السعر
              Text(
                'السعر: ${product.price} \$',
                style: Styles.style4.copyWith(
                  color: AppColors.primaryColorBold,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
