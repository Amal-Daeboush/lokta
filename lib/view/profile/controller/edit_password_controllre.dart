import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lokta/view/widgets/custom%20snack%20bar/custom_snack_bar.dart';

import '../../../core/class/crud.dart';
import '../../../core/class/status_request.dart';
import '../../../core/constant/api_links.dart';

class EditPasswordController extends GetxController {
  TextEditingController oldpassword = TextEditingController();
  TextEditingController newpassword = TextEditingController();
  TextEditingController new1password = TextEditingController();
  final GlobalKey<FormState> keyForm = GlobalKey<FormState>();
  StatusRequest statusRequest = StatusRequest.none;
   bool obscureText = false;
  changeObscureText() {
    obscureText = !obscureText;
    update();
  }
  String message='';

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'من فضلك املىء الحقل  ';
    }

    if (value.length < 8) {
      return 'يجب ان تكون كلمة السر لا تقل عن 8 محارف';
    }

    return null;
  }

  updatepassword() async {
    if (keyForm.currentState!.validate() &&
        newpassword.text == new1password.text) {
      statusRequest = StatusRequest.loading;
      update();

      var response = await ProfileDataController().updateProfile({
        '_method': 'PUT',
        'currentPassword': oldpassword.text,
        'newPassword': newpassword.text,
      });

      // تأجيل تحديث الحالة قبل عرض SnackBar
      if (response == StatusRequest.success) {
        statusRequest = StatusRequest.success;
        message= 'تم تغيير كلمة المرور بنجاح';
        update(); // تحديث الحالة قبل عرض SnackBar
        CustomSnackBar('تم تغيير كلمة المرور بنجاح', true);
        Get.back();
      } else if (response is String) {
        statusRequest = StatusRequest.failure;
        message='حدث خطأ';
        update(); // تحديث الحالة قبل عرض SnackBar
        Get.snackbar('خطأ', response);
      } else {
        statusRequest = StatusRequest.failure;
        message='حدث خطأ';
        update(); // تحديث الحالة قبل عرض SnackBar
        Get.snackbar('خطأ', 'حدث خطأ');
      }

      // مسح الحقول
      oldpassword.clear();
      new1password.clear();
      newpassword.clear();
    } else {
      Get.snackbar('خطأ', 'حدث خطأ ');
message='حدث خطأ';
      new1password.clear();
      newpassword.clear();
    }
    update();
    CustomSnackBar(message, true);
  }
}

class ProfileDataController {
  Crud crud = Crud();

  Future<dynamic> updateProfile(Map<String, dynamic> data) async {
    var response = await crud.postData(
      '${ApiLinks.changePassword}',
      data,
      ApiLinks().getHeaderWithToken(),
      false,
    );

    // إذا كانت النتيجة نجاح، ارجع StatusRequest.success
    return response.fold(
      (l) => l, // StatusRequest.success أو StatusRequest.failure
      (r) => r, // response كـ Map<String, dynamic> عند الفشل
    );
  }
}
