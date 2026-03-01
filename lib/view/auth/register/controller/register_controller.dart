import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lokta/core/class/crud.dart';
import 'package:lokta/core/constant/api_links.dart';
import 'package:lokta/view/auth/login/screen/login.dart';
import '../../../../core/class/status_request.dart';


class RegisterController extends GetxController {
  bool obscureText = false;
  changeObscureText() {
    obscureText = !obscureText;
    update();
  }
  StatusRequest statusRequest = StatusRequest.loading;
  bool isLoading = false;
  final GlobalKey<FormState> keyForm = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();


String? emailValidator(String? value) {
  if (value == null || value.isEmpty) {
    return ' من فضلك املىء الحقول';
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
    return 'من فضلك املىء الحقول';
  }

  if (value.length < 8) {
    return 'كلمة السر يجب ان تكون  لا تقل عن 8 محارف';
  }

  return null; 
}

  Future<dynamic> signUpModel(Map<String, dynamic> data) async {
    var response = await Crud().postData(
      '${ApiLinks.register}',
      data,
      ApiLinks().getHeader(),
      false,
    );

    return response.fold(
      (l) => l, 
      (r) => r, 
    );
  }

  signUp() async {
    if (keyForm.currentState!.validate()) {
      isLoading = true;
      statusRequest = StatusRequest.loading;
      update();

      var response = await signUpModel({
        'name': this.nameController.text,
        'email': this.emailController.text,
        'password': this.passwordController.text,
        //"type": '0'
      });

      print("Response: $response");

      if (response == StatusRequest.success) {
        Get.snackbar('نجاح', ' تم انشاء الحساب ...قم براجعة ايميلك من اجل تاكيد الحساب');
        statusRequest = StatusRequest.success;
        isLoading = false;
        Get.off(const LoginScreen());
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
