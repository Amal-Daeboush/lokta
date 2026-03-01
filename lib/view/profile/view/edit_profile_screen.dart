import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:lokta/core/class/status_request.dart';
import 'package:lokta/core/constant/api_links.dart';
import 'package:lokta/core/constant/const_data.dart';
import 'package:lokta/view/profile/controller/edit_profile_controller.dart';
import 'package:lokta/view/widgets/loading/custom_loading.dart';
import '../../../core/constant/app_colors.dart';
import '../../../core/constant/styles.dart';
import '../../auth/widget/custom_container_button/custom_container_button.dart';
import '../../auth/widget/text_field/custom_text_form_field.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios, size: 20.sp),
        ),
        title: Text(
          '  تعديل البروفايل',
          style: Styles.style1.copyWith(color: AppColors.black),
        ),
      ),
      body: GetBuilder(
        init: EditProfileController(),
        builder: (controller) {
          return controller.statusRequest == StatusRequest.loading
              ? Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 140.w,
                  vertical: 25.h,
                ),
                child: customLoadingIndictor(),
              )
              : SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Form(
                    key: controller.keyForm,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.charcoalGrey),
                            shape: BoxShape.circle,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: InkWell(
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              splashColor: Colors.transparent,
                              onTap: () => controller.dialogimage(),
                              child: CircleAvatar(
                                radius: 50.r,
                                child:
                                    (ConstData.image == "null" ||
                                            controller.NoInternet)
                                        ? const Icon(Iconsax.user, size: 30)
                                        : null,
                                backgroundImage:
                                    (ConstData.image == "null" ||
                                            controller.NoInternet)
                                        ? null
                                        : CachedNetworkImageProvider(
                                          '${ApiLinks.imagesStatic}${ConstData.image}',
                                        ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10.h),
                        CustomTextFormField(
                          hintText: '',
                          labelText: ' الاسم الجديد',
                          obscureText: false,
                          isPassWord: false,
                          controller: controller.name,
                        ),
                        /*   SizedBox(
                          height: 10.h,
                        ),
                        const CustomTextFormField(
                          hintText: '',
                          labelText: 'Username',
                          obscureText: false,
                          isPassWord: false,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        const CustomTextFormField(
                          hintText: '',
                          labelText: 'Full Name',
                          obscureText: false,
                          isPassWord: false,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        const CustomTextFormField(
                          hintText: ' ',
                          labelText: 'Email',
                          obscureText: false,
                          isPassWord: false,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        const CustomTextFormField(
                          hintText: ' ',
                          labelText: 'Secondary Email',
                          obscureText: false,
                          isPassWord: false,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        const CustomTextFormField(
                          hintText: ' ',
                          labelText: 'Phone Number',
                          obscureText: false,
                          isPassWord: false,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        const CustomTextFormField(
                          hintText: ' ',
                          labelText: 'Country/Region',
                          obscureText: false,
                          isPassWord: false,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        const CustomTextFormField(
                          hintText: ' ',
                          labelText: 'States',
                          obscureText: false,
                          isPassWord: false,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        const CustomTextFormField(
                          hintText: ' ',
                          labelText: 'Zip Code',
                          obscureText: false,
                          isPassWord: false,
                        ), */
                        SizedBox(height: 10.h),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: CustomContainerButton(
                            onTap: controller.updateprofile,
                            borderColor: AppColors.primaryColorBold,
                            color: AppColors.primaryColorBold,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              child: Text(
                                ' حفظ التغيرات',
                                style: Styles.style1.copyWith(
                                  color: AppColors.whiteColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  ),
                ),
              );
        },
      ),
    );
  }
}
