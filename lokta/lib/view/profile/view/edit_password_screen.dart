import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lokta/core/class/status_request.dart';
import 'package:lokta/core/constant/styles.dart';
import 'package:lokta/view/profile/controller/edit_password_controllre.dart';
import 'package:lokta/view/widgets/loading/custom_loading.dart';

import '../../../core/constant/app_colors.dart';
import '../../auth/widget/custom_container_button/custom_container_button.dart';
import '../../auth/widget/text_field/custom_text_form_field.dart';

class EditPasswordScreen extends StatelessWidget {
  const EditPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          leading: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: const Icon(
                Icons.arrow_back_ios,
                size: 20,
              )),
          title: Text(
            '  تغيير كلمة المرور',
            style: Styles.style1.copyWith(color: AppColors.black),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20),
            child: GetBuilder(
                init: EditPasswordController(),
                builder: (controller) {
                  return Form(
                    key: controller.keyForm,
                    child:
                    controller.statusRequest == StatusRequest.loading
                  ? Padding(
                      padding:  EdgeInsets.symmetric(
                          horizontal: 120.w, vertical: 50.h),
                      child: customLoadingIndictor(),
                    ): SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 10.h,
                          ),
                          CustomTextFormField(
                            hintText: ' ',
                            labelText: '  كلمة المرور القديمة',
                            obscureText: controller.obscureText,
                               onTapobscure: () {
                                  controller.changeObscureText();
                                },
                                icon: controller.obscureText
                                    ? const Icon(
                                        Icons.visibility_off,
                                        color: AppColors.lightGrey3,
                                        size: 15,
                                      )
                                    : const Icon(
                                        Icons.visibility,
                                        color: AppColors.lightGrey3,
                                        size: 15,
                                      ),
                            isPassWord: true,
                            controller: controller.oldpassword,
                            validator: controller.passwordValidator,
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          CustomTextFormField(
                               onTapobscure: () {
                                  controller.changeObscureText();
                                },
                                icon: controller.obscureText
                                    ? const Icon(
                                        Icons.visibility_off,
                                        color: AppColors.lightGrey3,
                                        size: 15,
                                      )
                                    : const Icon(
                                        Icons.visibility,
                                        color: AppColors.lightGrey3,
                                        size: 15,
                                      ),
                            hintText: ' ',
                            labelText:  "كلمة المرور الجديدة",
                            obscureText: controller.obscureText,
                            isPassWord: true,
                            controller: controller.newpassword,
                            validator: controller.passwordValidator,
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          CustomTextFormField(
                            validator: controller.passwordValidator,
                            hintText: ' ',
                            labelText: ' تأكيد كلمة المرور',
                            obscureText: controller.obscureText,
                               onTapobscure: () {
                                  controller.changeObscureText();
                                },
                                icon: controller.obscureText
                                    ? const Icon(
                                        Icons.visibility_off,
                                        color: AppColors.lightGrey3,
                                        size: 15,
                                      )
                                    : const Icon(
                                        Icons.visibility,
                                        color: AppColors.lightGrey3,
                                        size: 15,
                                      ),
                            isPassWord: true,
                            controller: controller.new1password,
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          CustomContainerButton(
                            onTap: controller.updatepassword,
                            borderColor: AppColors.primaryColorBold,
                            color: AppColors.primaryColorBold,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 5),
                              child: 
                                   Text(
                                      ' حفظ التغيرات',
                                      style: Styles.style1
                                          .copyWith(color: AppColors.whiteColor),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
          ),
        ));
  }
}
