import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_sizes.dart';
import '../../../../core/constant/styles.dart';
import '../../../widgets/loading/custom_loading.dart';
import '../../login/screen/login.dart';
import '../../widget/custom_container_button/custom_button_login.dart';
import '../../widget/logo/custom_logo.dart';
import '../../widget/text_field/custom_text_form_field.dart';
import '../controller/register_controller.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //final controller = Get.put(LoginController());
    return Scaffold(
      body: GetBuilder(
          init: RegisterController(),
          builder: (controller) {
            return controller.isLoading
                ? Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 150.w, vertical: 100.h),
                    child: customLoadingIndictor(),
                  )
                : SafeArea(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppSizes.defaultSpace),
                        child: Form(
                          key: controller.keyForm,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: 80.h,
                              ),
                              const CustomLogo(),
                              Text(
                                'مرحبا, انشىء حساب جديد',
                                style: Styles.style3,
                              ),
                              SizedBox(
                                height: 5.h,
                              ),
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                        text: 'هل لديك حساب   ?',
                                        style: Styles.style1.copyWith(
                                            color: AppColors.lightGrey)),
                                    TextSpan(
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            Get.off(
                                                const LoginScreen()); // الانتقال إلى شاشة التسجيل
                                          },
                                        text: ' سجل دخول ',
                                        style: Styles.style1.copyWith(
                                            color: AppColors.primaryColorBold)),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 20.h,
                              ),
                              CustomTextFormField(
                                controller: controller.nameController,
                                hintText: 'الاسم',
                                obscureText: false,
                                isPassWord: false,
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              CustomTextFormField(
                                controller: controller.emailController,
                                hintText: 'الايميل ',
                                obscureText: false,
                                isPassWord: false,
                                validator: controller.emailValidator,
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              CustomTextFormField(
                                controller: controller.passwordController,
                                hintText: 'كلمة السر',
                                obscureText: false,
                                isPassWord: false,
                                validator: controller.passwordValidator,
                              ),
                              SizedBox(
                                height: 15.h,
                              ),
                              CustomButtonLogin(
                                onTap: controller.signUp,
                                isLogin: true,
                                textn: true,
                              ),
                              SizedBox(
                                height: 5.h,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
          }),
    );
  }
}
