import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/constant/app_sizes.dart';
import '../../login/screen/login.dart';
import 'package:lokta/core/constant/app_colors.dart';
import '../../../../core/constant/styles.dart';
import '../../register/view/register_screen.dart';
import '../../widget/custom_container_button/custom_button_login.dart';

import '../../widget/logo/custom_logo.dart';

class AuthenticationScreen extends StatelessWidget {
  const AuthenticationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.defaultSpace),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 100.h,
            ),
            CustomLogo(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'اشترِ وبيع أي شيء – بسرعة وسهولة وأمان',
                style:
                    Styles.style12.copyWith(color: AppColors.primaryColorBold),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(
              height: 50.h,
            ),
            CustomButtonLogin(
                onTap: () => Get.off(const LoginScreen()),
                isLogin: true,
                textn: false),
            SizedBox(
              height: 10.h,
            ),
            CustomButtonLogin(
                onTap: () => Get.off(const RegisterScreen()),
                isLogin: false,
                textn: false),
            SizedBox(
              height: 20.h,
            ),
          ],
        ),
      ),
    ));
  }
}
