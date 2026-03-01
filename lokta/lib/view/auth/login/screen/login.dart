import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lokta/view/auth/forget%20password/view/forget_password_screen.dart';

import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_sizes.dart';
import '../../../../core/constant/styles.dart';
import '../../../widgets/loading/custom_loading.dart';
import '../../register/view/register_screen.dart';
import '../../widget/custom_container_button/custom_button_login.dart';
import '../../widget/logo/custom_logo.dart';
import '../../widget/text_field/custom_text_form_field.dart';
import '../controller/login_controller.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //final controller = Get.put(LoginController());
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: AppSizes.defaultSpace),
            child: GetBuilder(
                init: LoginController(),
                builder: (controller) {
                  return controller.isLoading
                      ? Padding(
                          padding:  EdgeInsets.symmetric(
                              horizontal: 100.w, vertical: 100.h),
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
                              Text('من فضلك ادخل ايميلك وكلمة السر',
                                  style: Styles.style1
                                      .copyWith(color: AppColors.lightGrey)),
                              SizedBox(
                                height: 5.h,
                              ),
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                        text: 'او  ',
                                        style: Styles.style1.copyWith(
                                            color: AppColors.lightGrey)),
                                    TextSpan(
                                        text: 'انشىء حساب جديد ',
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            Get.off(
                                                const RegisterScreen()); // الانتقال إلى شاشة التسجيل
                                          },
                                        style: Styles.style1.copyWith(
                                            color: AppColors.primaryColorBold)),
                                  ],
                                ),
                              ),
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
                                controller: controller.passwordController,
                                validator: controller.passwordValidator,
                                hintText: 'كلمة السر',
                                obscureText: controller.obscureText,
                                isPassWord: true,
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              CustomButtonLogin(
                                onTap: controller.Login,
                                textn: false,
                                isLogin: true,
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              TextButton(
                                  onPressed: () {
                                    Get.off(ForgetPasswordScreen());
                                  },
                                  child: Text(
                                    'هل نسيت كلمة السر ؟ ',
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
