import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lokta/core/constant/styles.dart';
import 'package:lokta/view/notification/widgets/custom_notf.dart';

import '../../../core/constant/app_colors.dart';


class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Your Notifications',
          style: Styles.style1.copyWith(color: AppColors.black),
        ),
      ),
      body: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 5,
          ),
          child: ListView.separated(
            separatorBuilder: (context, index) => SizedBox(height: 2.h),
            itemCount: 5,
            itemBuilder: (context, index) => CustomNotfification(),
          )),
    );
  }}