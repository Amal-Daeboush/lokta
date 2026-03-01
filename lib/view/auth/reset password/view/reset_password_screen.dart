import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lokta/view/auth/reset%20password/controller/reset_password_controller.dart';
import 'package:lokta/view/widgets/loading/custom_loading.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_sizes.dart';
import '../../../../core/constant/styles.dart';
import '../../widget/custom_container_button/custom_button_next.dart';
import '../../widget/logo/custom_logo.dart';
import '../../widget/otp/custom_otp.dart';

class ResetPasswordScreen extends StatelessWidget {
  final String email;

  const ResetPasswordScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: GetBuilder(
          init: ResetPasswordController(email: email),
          builder: (controller) {
            return controller.isLoading
                ? Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 100.w,
                    vertical: 100.h,
                  ),
                  child: Center(child: customLoadingIndictor()),
                )
                : Form(
                  key: controller.keyForm,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSizes.defaultSpace,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: 80.h),
                          const CustomLogo(),
                          Text('تحقق من ايميلك ', style: Styles.style3),
                          SizedBox(height: 5.h),
                          Text(
                            'ادخل الكود الذي تم ارساله الى ايميلك',
                            style: Styles.style1.copyWith(
                              color: AppColors.lightGrey,
                            ),
                          ),
                          SizedBox(height: 20.h),
                          OtpVerificationTextField(),
                          SizedBox(height: 20.h),
                          CustomButtonNext(onTap: controller.Resetpassword),
                        ],
                      ),
                    ),
                  ),
                );
          },
        ),
      ),
    );
  }
}
