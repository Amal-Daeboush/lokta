import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lokta/core/constant/app_image_asset.dart';
import 'package:lokta/view/splash/controller/splash_controller.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: GetBuilder(
        init: SplashController(),
        builder: (controller) {
          return Center(child: Image.asset(AppImageAsset.logo,height: 300.h,));
        }
      ),
    );
  }
}