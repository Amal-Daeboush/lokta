import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:lokta/core/constant/api_links.dart';
import 'package:lokta/core/constant/app_colors.dart';
import 'package:lokta/core/sevices/sevices.dart';
import 'package:lokta/view/profile/controller/profile_controller.dart';
import 'package:lokta/view/profile/view/about_us_screen.dart';
import 'package:lokta/view/profile/view/edit_password_screen.dart';
import 'package:lokta/view/profile/view/edit_profile_screen.dart';
import 'package:lokta/view/profile/widgets/profile_row.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constant/const_data.dart';
import '../../../core/constant/styles.dart';
import '../../auth/authentication/view/authentication_screen.dart';
import '../../auth/widget/custom_container_button/custom_container_button.dart';
import '../../widgets/custom snack bar/custom_snack_bar.dart';

class ProfileScreen extends StatelessWidget {
  final ProfileController controller = Get.put(ProfileController());
  // const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
        child: Obx(() {
          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.charcoalGrey),
                              shape: BoxShape.circle,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: CircleAvatar(
                                radius: 70.r,
                                child:
                                    (ConstData.image == "null" ||
                                            controller.NoInternet)
                                        ? const Icon(Iconsax.user, size: 30)
                                        : null,
                                backgroundImage:
                                    (ConstData.image == "null" ||
                                            controller.NoInternet)
                                        ? null
                                        : NetworkImage(
                                          '${ApiLinks.imagesStatic}${controller.image.value}',
                                        ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Center(
                          child: Text(
                            controller.name.value,
                            style: Styles.style1.copyWith(
                              color: AppColors.black,
                            ),
                          ),
                        ),
                        SizedBox(height: 10.h),
                          Center(
                            child: Text(
                                ' ${controller.email.value}',
                                style: Styles.style5.copyWith(
                                  color: AppColors.charcoalGrey,
                                ),
                              ),
                          ),
                           
                        
                        SizedBox(height: 20.h),
                        ProfileRow(
                          title: 'تعديل معلوماتي',
                          onPressed: () => Get.to(const EditProfileScreen()),
                        ),
                        SizedBox(height: 15.h),
                        ProfileRow(
                          title: 'تعديل كلمة السر',
                          onPressed: () => Get.to(const EditPasswordScreen()),
                        ),
                        SizedBox(height: 15.h),
                        ProfileRow(
                          title: ' من نحن ؟',
                          onPressed: () => Get.to(const AboutUsScreen()),
                        ),
                        SizedBox(height: 15.h),
                        ProfileRow(
                          title: ' تسجيل الخروج',
                          onPressed: () async {
                            Get.defaultDialog(
                              title: '',
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Get.back();
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 5,
                                    ),
                                    child: Text('لا', style: Styles.style4),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () async {
                                    // Log out and navigate to the authentication screen
                                    print("تسجيل خروج ...");
                                    await MyServices().clear();
                                    Get.offAll(const AuthenticationScreen());
                                    CustomSnackBar('تم تسجيل الخروج', true);
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 5,
                                    ),
                                    child: Text(
                                      'نعم',
                                      style: Styles.style4.copyWith(
                                        color: AppColors.red,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                              content: Text(
                                'هل ترغب بتسجيل الخروج؟',
                                style: Styles.style1,
                              ),
                            );
                          },
                        ),

                        // Spacer()
                      ],
                    ),
                  ),
                ),
              ),
              Center(
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: ' تنفيذ شركة',
                        style: Styles.style1.copyWith(
                          color: AppColors.black,
                          fontSize: 15.sp,
                        ),
                      ),
                      TextSpan(
                        text: ' High Level Technology ',
                        style: Styles.style18bold.copyWith(
                          color: AppColors.black,
                          fontSize: 15.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Center(
                  child: InkWell(
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    onTap: () async {
                      final Uri url = Uri.parse(
                        'https://highleveltecknology.com/',
                      );
                      if (await canLaunchUrl(url)) {
                        await launchUrl(
                          url,
                          mode: LaunchMode.externalApplication,
                        );
                      } else {
                        Get.snackbar('خطأ', 'تعذر فتح الرابط');
                      }
                    },
                    child: Text(
                      'https://highleveltecknology.com/',
                      style: Styles.style4.copyWith(
                        color: AppColors.primaryColorBold,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10.h),
            ],
          );
        }),
      ),
    );
  }
}
