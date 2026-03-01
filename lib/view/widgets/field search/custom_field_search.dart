import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/constant/app_colors.dart';

// ignore: must_be_immutable
class CustomFieldSearch extends StatelessWidget {
  void Function(String)? onChanged;
  TextEditingController? controller =TextEditingController();
   CustomFieldSearch({super.key, required this.isorderScreen, this.controller,this.onChanged});

  final bool isorderScreen;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      //width: isorderScreen?250.w:200.w,
      height: 50.h,
      child: Container(
       margin: EdgeInsets.symmetric(horizontal: 5),
       padding: EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
         
         color:isorderScreen? AppColors.whiteColor3:AppColors.whiteColor,
            borderRadius: BorderRadius.circular(20)),
        child: Row(
        
          children: [
        
            Expanded(
            
              child: TextFormField(
                onChanged: onChanged,
                controller:controller ,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: isorderScreen? AppColors.whiteColor3:AppColors.whiteColor,
                  hintText: 'ابحث هنا',
                  hintStyle: TextStyle(
                    fontWeight: FontWeight.w400,
                    color: isorderScreen
                        ? const Color.fromARGB(255, 74, 122, 206)
                        : Colors.grey,
                    fontSize: 14.sp, // حجم النص
                  ),
                  contentPadding:
                       EdgeInsets.symmetric(vertical: 15.h, horizontal: 10.w),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color:isorderScreen? AppColors.whiteColor3:AppColors.whiteColor),
                  ),
                  focusedBorder: OutlineInputBorder(
 borderRadius: BorderRadius.circular(20),
                    borderSide:
                         BorderSide(color:isorderScreen? AppColors.whiteColor3:AppColors.whiteColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color:isorderScreen? AppColors.whiteColor3:AppColors.whiteColor),
                  ),
                ),
              ),
            ),
                Container(
              decoration:  BoxDecoration(
                shape: BoxShape.circle,
                color:isorderScreen? const Color.fromARGB(255, 90, 134, 209):AppColors.primaryColorBold
              //  color: AppColors.primaryColorBold,
              ),
              child:const Padding(
                padding: const EdgeInsets.all(8.0),
                child:  Icon(
                  Iconsax.search_normal,
                  color: AppColors.whiteColor,
                  size: 15, 
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
