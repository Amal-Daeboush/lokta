import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constant/app_colors.dart';
import '../../../core/constant/app_image_asset.dart';
import '../../../core/constant/styles.dart';

class CustomNotfification extends StatelessWidget {
  const CustomNotfification({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
                leading: CircleAvatar(
                  radius: 25.r,
                  backgroundImage: AssetImage(AppImageAsset.logo),
                          //   child: Image.asset(AppImageAsset.profile,fit: BoxFit.fill,),
                ),
                title: Text(
                  'new notificatin',
                  style:
                      Styles.style1.copyWith(color: AppColors.black),
                ),
               
                trailing: Text(
                  '18:30',
                  style: Styles.style4.copyWith(color: AppColors.greyColor),
                ), 
              );
  }
}