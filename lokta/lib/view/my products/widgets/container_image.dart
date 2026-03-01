import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:lokta/core/constant/app_colors.dart';

class ContainerImage extends StatelessWidget {
  final void Function()? onTap;
  final File? selectedImage1;
  const ContainerImage({super.key, this.onTap, this.selectedImage1});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap:  onTap,
        child: Container(
          //      width: HelperFunctions.screenWidth() / 3,
          height: 170.h,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.lightGrey),
            borderRadius: BorderRadius.all(Radius.circular(15.r)),
          ),
          child:
              selectedImage1 != null
                  ? ClipRRect(
                    borderRadius: BorderRadius.circular(15.r),
                    child: Image.file(
                      selectedImage1!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  )
                  : const Center(child:  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Iconsax.gallery_export),
                      Text('ارفع صورة '),
                    ],
                  )),
        ),
      ),
    );
  }
}
