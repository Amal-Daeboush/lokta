import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lokta/core/class/crud.dart';
import 'package:lokta/core/class/status_request.dart';
import 'package:lokta/core/constant/api_links.dart';
import 'package:lokta/view/auth/login/screen/login.dart';

class ResetPasswordController extends GetxController {
  StatusRequest statusRequest = StatusRequest.loading;
  bool isLoading = false;
  TextEditingController emailController = TextEditingController();
  final String email;
  final GlobalKey<FormState> keyForm = GlobalKey<FormState>();
  // static VerificationController instance = Get.find();
  late String phoneNumber;
  String? verificationCode;

  ResetPasswordController({required this.email});
  // RxInt counter = 60.obs;
  // Timer? timer;
  // waiting() {
  //   timer = Timer.periodic(const Duration(seconds: 1), (timer) {
  //     if (counter.value == 0) {
  //       counter.value = 60;
  //       timer.cancel();
  //       return;
  //     }
  //     counter--;
  //   });
  // }

  void checkVerificationCode() {
    if (verificationCode == '1234') {
      Get.off(const LoginScreen());
    } else {
      Get.snackbar("تنبيه", "ادخل رقم صحيح");
    }
  }

  Future<dynamic> resetpasswordModel(Map<String, dynamic> data) async {
    var response = await Crud().postData(
      '${ApiLinks.resetpassword}',
      data,
      ApiLinks().getHeader(),
      false,
    );

    return response.fold((l) => l, (r) => r);
  }

  Resetpassword() async {
    if (keyForm.currentState!.validate()) {
      isLoading = true;
      statusRequest = StatusRequest.loading;
      update();

      var response = await resetpasswordModel({
        'email': email,
        "otp": verificationCode,
      });

      print("Response: $response");

      if (response == StatusRequest.success) {
        Get.snackbar('نجاح', '  تم ارسال  كلمة السر الجديدة الى الايميل ');
        statusRequest = StatusRequest.success;
        isLoading = false;

        Get.off(const LoginScreen());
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

      // emailController.clear();

      update();
    } else {
      Get.snackbar('خطأ', 'من فضلك املىء الحقل');
      //  emailController.clear();
    }
  }
}
