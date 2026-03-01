import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lokta/core/class/status_request.dart';
import 'package:lokta/core/constant/api_links.dart';
import 'package:lokta/view/bottom%20nav%20bar/view/bottom_nav_bar_screen.dart';
import '../../../../core/class/crud.dart';

class LoginController extends GetxController {
  StatusRequest statusRequest = StatusRequest.loading;
  bool isLoading = false;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool obscureText = false;
  changeObscureText() {
    obscureText = !obscureText;
    update();
  }String? emailValidator(String? value) {
  if (value == null || value.isEmpty) {
    return 'من فضلك املء الحقل';
  }

  // التحقق من صحة البريد الإلكتروني
  String pattern =
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  RegExp regex = RegExp(pattern);

  if (!regex.hasMatch(value)) {
    return 'ادخل شكل ايميل صحيح';
  }

  return null; 
}

String? passwordValidator(String? value) {
  if (value == null || value.isEmpty) {
    return 'من فضلك املىء الحقل';
  }

  if (value.length < 8) {
    return 'يجب ان تكون كلمة السر لا تقل عن 8 محارف';
  }

  return null; 
}

  final GlobalKey<FormState> keyForm = GlobalKey<FormState>();
  Future<dynamic> loginModel(Map<String, dynamic> data) async {
    var response = await Crud().postData(
      '${ApiLinks.login}',
      data,
      ApiLinks().getHeader(),
      true,
    );

    return response.fold(
      (l) => l, // StatusRequest.success أو StatusRequest.failure
      (r) => r, // response كـ Map<String, dynamic> عند الفشل
    );
  }

Login() async {
  if (keyForm.currentState!.validate()) {
    isLoading = true;
    statusRequest = StatusRequest.loading;
    update();

    var response = await loginModel({
      'email': emailController.text,
      'password': passwordController.text,
    });

    print("Response: $response"); // ✅ طباعة الاستجابة للتحقق منها

    if (response == StatusRequest.success) {
      Get.snackbar('نجاح', 'تم تسجيل الدخول');
      statusRequest = StatusRequest.success;
      isLoading = false;
      Get.off(NavBottomBarScreen());
    } else if (response is String) {
      // ✅ عرض رسالة الخطأ بشكل مناسب
      Get.snackbar('Error', response);
      isLoading = false;
      statusRequest = StatusRequest.failure;
    } else {
      Get.snackbar('خطأ', 'حدث خطأ');
      isLoading = false;
      statusRequest = StatusRequest.failure;
    }

    emailController.clear();
    passwordController.clear();
    update();
  } else {
    Get.snackbar('خطأ', 'من فضلك املىء الحقول');
    emailController.clear();
    passwordController.clear();
  }
}



}

  /* void login() {
    if (keyForm.currentState?.validate() ?? false) {
      Get.off(const NavBottomBarScreen());
    } else {
      Get.snackbar(
        'Error',
        'Please correct the errors in the form',
        backgroundColor: AppColors.whiteColor2,
      );
    }
  } */
  /*  signIn() async {
    if (keyForm.currentState!.validate()) {
      isLoading = true;
      statusRequest = StatusRequest.loading;
      update();

      var result = await Crud().postData(
          ApiLinks.login,
          {
            'email': this.emailController.text,
            'password': this.passwordController.text,
          },
          ApiLinks().getHeader(),
          true);

      result.fold((left) {
        isLoading = false;
        statusRequest = left;
        update();

        Get.snackbar('Success', 'Registration successful');
        if (statusRequest == StatusRequest.success) {
          Get.off(NavBottomBarScreen());
        }
      }, (right) {
        isLoading = false;

        var errorMessage = _parseErrors(right);
        Get.snackbar('Error', errorMessage);
        update();
      });
    }
  } */

  /* String _parseErrors(String responseBody) {
    try {
      print('Server response: $responseBody');

      var decoded = json.decode(responseBody);

      var errorMessage = decoded['message'] ?? 'Unknown error occurred';

      if (decoded['errors'] != null) {
        var errors = decoded['errors'];
        errorMessage += '\n';
        errors.forEach((field, messages) {
          errorMessage += '${field.toUpperCase()}: ${messages.join(", ")}\n';
        });
      }

      return errorMessage.trim();
    } catch (e) {
      print('Error parsing server response: $e');

      return responseBody.isNotEmpty
          ? responseBody
          : 'Error: Invalid server response';
    }
  } */

