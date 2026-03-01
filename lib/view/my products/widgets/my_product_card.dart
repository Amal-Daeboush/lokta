import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:lokta/core/class/helper_functions.dart';
import 'package:lokta/core/constant/app_colors.dart';
import 'package:lokta/core/constant/styles.dart';
import 'package:lokta/data/model/my_product_model.dart';

class MyProductCard extends StatelessWidget {
  final void Function() delete;
  final MyProductModel product;
  final void Function()? edit;
  const MyProductCard({super.key, required this.product, required this.delete, this.edit});

  @override
  Widget build(BuildContext context) {
    String curr;
    if (product.currency == 'sy') {
      curr = 'ل.س';
    } else {
      curr = '\$';
    }
    return Container(
      width: HelperFunctions.screenWidth(),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: const Color.fromARGB(174, 224, 224, 224).withOpacity(0.15),
      ),
      child: Padding(
        padding:  EdgeInsets.all(8.0.sp),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 130.h,
              width: 130.w,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: CachedNetworkImage(
                  imageUrl: '${product.images.first}',
                  fit: BoxFit.cover,
                  placeholder:
                      (c, u) =>
                          const Center(child: CircularProgressIndicator()),
                  errorWidget: (c, u, e) => const Icon(Icons.error),
                ),
              ),
            ),
            SizedBox(width: 15.w),
            Expanded(
              child: Column(
                   mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: Styles.style4,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 5.w),
                  Text(
                    product.description,
                    style: Styles.style5,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 10.w),
                  Text(
                    '${product.price.toString()} ${curr}',
                    style: Styles.style4,
                   
                    
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: delete,
                        icon: Icon(Iconsax.trash, color: AppColors.red),
                      ),
                      SizedBox(width: 20.w),
                      IconButton(
                        onPressed:edit,
                        
                        icon: Icon(Iconsax.edit, color: Colors.green),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Text(
              product.status == 'pending'
                  ? 'قيد الانتظار'
                  : product.status == 'rejected'
                  ? 'مرفوض'
                  : 'مكتملة',
              style: Styles.style12.copyWith(
                color:
                    product.status == 'pending'
                        ? Colors.green
                        : product.status == 'rejected'
                        ? AppColors.red
                        : AppColors.primaryColorBold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
