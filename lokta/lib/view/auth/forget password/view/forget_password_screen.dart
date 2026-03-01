import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lokta/view/auth/forget%20password/controller/forget_password_controller.dart';
import 'package:lokta/view/auth/login/screen/login.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_sizes.dart';
import '../../../../core/constant/styles.dart';
import '../../../widgets/loading/custom_loading.dart';
import '../../reset password/view/reset_password_screen.dart';
import '../../widget/custom_container_button/custom_button_next.dart';
import '../../widget/logo/custom_logo.dart';
import '../../widget/text_field/custom_text_form_field.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: AppSizes.defaultSpace),
            child: GetBuilder(
                init: ForgetPasswordController(),
                builder: (controller) {
                  return controller.isLoading
                      ? Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 100,vertical: 100),
                          child: Center(child: customLoadingIndictor()),
                        )
                      : Form(
                          key: controller.keyForm,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: 100.h,
                              ),
                              const CustomLogo(),
                              Text('ادخل ايميلك لاستعادة كلمة المرور',
                                  textAlign: TextAlign.center,
                                  style: Styles.style1
                                      .copyWith(color: AppColors.lightGrey)),
                              SizedBox(
                                height: 20.h,
                              ),
                              CustomTextFormField(
                                controller: controller.emailController,
                                hintText: 'الايميل',
                                obscureText: false,
                                isPassWord: false,
                                validator: controller.emailValidator,
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              CustomButtonNext(
                                //   onTap: controller.ForgetPass,
                                onTap: () => controller.ForgetPass(),
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              TextButton(
                                  onPressed: () {
                                    Get.off(const LoginScreen());
                                  },
                                  child: Text(
                                    'هل تتذكر كلمة المرور الخاصة بك؟ ',
                                    style: Styles.style1.copyWith(
                                        color: AppColors.primaryColorBold),
                                  )),
                              SizedBox(
                                height: 5.h,
                              ),
                            ],
                          ),
                        );
                }),
          ),
        ),
      ),
    );
  }
}
