import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lokta/core/class/status_request.dart';
import 'package:lokta/core/constant/api_links.dart';
import 'package:lokta/view/auth/reset%20password/view/reset_password_screen.dart';
import 'package:lokta/view/bottom%20nav%20bar/view/bottom_nav_bar_screen.dart';
import '../../../../core/class/crud.dart';

class ForgetPasswordController extends GetxController {
  StatusRequest statusRequest = StatusRequest.loading;
  bool isLoading = false;
  TextEditingController emailController = TextEditingController();

  bool obscureText = false;
  changeObscureText() {
    obscureText = !obscureText;
    update();
  }

  String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'من فضلك املىء الحقل';
    }

    // التحقق من صحة البريد الإلكتروني
    String pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
    RegExp regex = RegExp(pattern);

    if (!regex.hasMatch(value)) {
      return 'من فضلك ادخل شكل ايميل صحيح';
    }

    return null;
  }

  final GlobalKey<FormState> keyForm = GlobalKey<FormState>();
  Future<dynamic> forgetpassModel(Map<String, dynamic> data) async {
    var response = await Crud().postData(
      '${ApiLinks.forgetpassword}',
      data,
      ApiLinks().getHeader(),
      false,
    );

    return response.fold((l) => l, (r) => r);
  }

  ForgetPass() async {
    if (keyForm.currentState!.validate()) {
      isLoading = true;
      statusRequest = StatusRequest.loading;
      update();

      var response = await forgetpassModel({'email': emailController.text});

      print("Response: $response");

      if (response == StatusRequest.success) {
        Get.snackbar('نجاح', '  تم ارسال الكود للايميل ');
        statusRequest = StatusRequest.success;
        isLoading = false;
        
        Get.off(ResetPasswordScreen(email: emailController.text,));
      } else if (response is String) {
        // ✅ عرض رسالة الخطأ بشكل مناسب
        Get.snackbar('خطأ', response);
        isLoading = false;
        statusRequest = StatusRequest.failure;
      } else {
        Get.snackbar('خطأ', 'حدث خطأ    ');
        isLoading = false;
        statusRequest = StatusRequest.failure;
      }

      emailController.clear();

      update();
    } else {
      Get.snackbar('خطأ', 'من فضلك املىء الحقل');
      emailController.clear();
    }
  }
}
