import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../core/constant/app_colors.dart';
import '../controller/bottom_nav_controller.dart';

class NavBottomBarScreen extends StatelessWidget {
  const NavBottomBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //   final BottomNavBarController controller = Get.put(BottomNavBarController());

    return GetBuilder<BottomNavBarController>(
      init: BottomNavBarController(),
      builder: (controller) {
        return Scaffold(
          body: controller.pages[controller.page],
          bottomNavigationBar: BottomNavigationBar(
            showSelectedLabels: false,
            showUnselectedLabels: false,
            backgroundColor: AppColors.whiteColor,
            onTap: controller.onTap,
            selectedIconTheme: const IconThemeData(
              size: 27,
              color: AppColors.primaryColorBold,
            ),
            unselectedIconTheme: const IconThemeData(
              size: 24,
              color: AppColors.greyColor2,
            ),
            currentIndex: controller.page,
            items: const [
              BottomNavigationBarItem(icon: Icon(Iconsax.home), label: "Home"),

              BottomNavigationBarItem(
                icon: Icon(Iconsax.messages_2),
                label: "chat",
              ),

              BottomNavigationBarItem(
                icon: Icon(Iconsax.shop),
                label: "Products",
              ),
              BottomNavigationBarItem(
                icon: Icon(Iconsax.user),
                label: "Profile",
              ),
            ],
          ),
        );
      },
    );
  }
}
