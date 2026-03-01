import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lokta/core/constant/app_colors.dart';
import 'package:lokta/core/constant/app_image_asset.dart';
import 'package:lokta/core/constant/styles.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: const Icon(Icons.arrow_back_ios, size: 20),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(AppImageAsset.logo, height: 100, width: 100),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    'سوق لشراء وبيع كل شيء - من السيارات والعقارات إلى الإلكترونيات والموضة.',
                    style: Styles.style1,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            Text(
              'معلومات المتجر',
              style: Styles.style1.copyWith(fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 15.h),

            // رقم الهاتف
            InkWell(
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              splashColor: Colors.transparent,
              onTap: () async {
                final Uri phoneUri = Uri.parse('tel:+963986900375');
                if (await canLaunchUrl(phoneUri)) {
                  await launchUrl(phoneUri);
                } else {
                  Get.snackbar('خطأ', 'تعذر فتح تطبيق الاتصال');
                }
              },
              child: const Row(
                children: [
                  Icon(Icons.phone, color: AppColors.greyColor),
                  SizedBox(width: 10),
                  Text(
                    'اتصل بنا',
                    style: TextStyle(color: AppColors.greyColor),
                  ),
                  SizedBox(width: 10),
                  Text(
                    '963986900375',
                    style: TextStyle(color: AppColors.primaryColorBold),
                  ),
                ],
              ),
            ),

            SizedBox(height: 15.h),

            // البريد الإلكتروني
            InkWell(
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              splashColor: Colors.transparent,
              onTap: () async {
                final Uri emailUri = Uri(
                  scheme: 'mailto',
                  path: 'loktasyr@gmail.com',
                  query: 'subject=استفسار&body=مرحبًا،',
                );
                if (await canLaunchUrl(emailUri)) {
                  await launchUrl(emailUri);
                } else {
                  Get.snackbar('خطأ', 'تعذر فتح تطبيق البريد');
                }
              },
              child: const Row(
                children: [
                  Icon(Icons.email, color: AppColors.greyColor),
                  SizedBox(width: 10),
                  Text(
                    'راسلنا عبر البريد الإلكتروني:',
                    style: TextStyle(color: AppColors.greyColor),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'loktasyr@gmail.com',
                    style: TextStyle(color: AppColors.primaryColorBold),
                  ),
                ],
              ),
            ),

            SizedBox(height: 15.h),

            // رابط الموقع
            Row(
              children: [
                const Text(
                  'زورنا في موقعنا الالكتروني',
                  style: TextStyle(color: AppColors.greyColor),
                ),
                const SizedBox(width: 10),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: InkWell(
                    onTap: () async {
                      final Uri url = Uri.parse('https://lokta.sy');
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
                      'https://lokta.sy',
                      style: Styles.style4.copyWith(
                        color: AppColors.primaryColorBold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
