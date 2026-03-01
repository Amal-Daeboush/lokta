/* import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lokta/core/constant/styles.dart';
import 'package:lokta/data/model/offers_model.dart';
import 'package:lokta/data/model/pyment_model.dart';
import 'package:lokta/view/auth/widget/text_field/custom_text_form_field.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:lokta/view/offers/widget/custom_dialog.dart';
import '../../../core/class/crud.dart';
import '../../../core/class/status_request.dart';
import '../../../core/constant/api_links.dart';

class OffersController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController textController = TextEditingController();

  StatusRequest statusRequest = StatusRequest.loading;
  List<OffersModel> offers = [];
  String message = '';
  RxString selectOffer = 'normal'.obs;
  RxString selectPayment = ''.obs;

  List<Datum> payment = [];

  Rx<File?> imageFile = Rx<File?>(null);

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      imageFile.value = File(pickedFile.path);
    }
  }

  Future<dynamic> getOffers() async {
    statusRequest = StatusRequest.loading;
    update();

    Crud crud = Crud();
    var response = await crud.getData(
      ApiLinks.getOffers,
      ApiLinks().getHeaderWithToken(),
    );

    response.fold(
      (failure) {
        if (failure == StatusRequest.offlineFailure) {
          statusRequest = StatusRequest.offlineFailure;
          message = 'تحقق من الاتصال بالانترنت';
          Get.snackbar(
            'Error',

            message,
            snackPosition: SnackPosition.TOP,
          ); // عرض رسالة الخطأ
        } else {
          statusRequest = StatusRequest.failure;
          message = 'حدث خطأ';
          Get.snackbar(
            'Error',
            message,
            snackPosition: SnackPosition.TOP,
          ); // عرض رسالة الخطأ
        }
        update();
      },

      (data) {
        if (data != null) {
          offers = List<OffersModel>.from(
            data.map((x) => OffersModel.fromJson(x)),
          );
          print(
            "/////////////////////////${offers[1].title}///////////////////////",
          );
          statusRequest = StatusRequest.success;
        } else {
          statusRequest = StatusRequest.failure;
          message = 'حدث خطأ';
          offers = [];

          Get.snackbar(
            'خطأ',
            message,
            snackPosition: SnackPosition.TOP,
          ); // عرض رسالة الخطأ
        }
        update();
      },
    );
  }

  Future<dynamic> getPayment() async {
    statusRequest = StatusRequest.loading;
    update();

    Crud crud = Crud();
    var response = await crud.getData(
      ApiLinks.getPayment,
      ApiLinks().getHeaderWithToken(),
    );

    response.fold(
      (failure) {
        if (failure == StatusRequest.offlineFailure) {
          statusRequest = StatusRequest.offlineFailure;
          message = 'تحقق من الاتصال بالانترنت';
          Get.snackbar(
            'Error',
            message,
            snackPosition: SnackPosition.TOP,
          ); // عرض رسالة الخطأ
        } else {
          statusRequest = StatusRequest.failure;
          message = 'حدث خطأ';
          Get.snackbar(
            'Error',
            message,
            snackPosition: SnackPosition.TOP,
          ); // عرض رسالة الخطأ
        }
        update();
      },

      (data) {
        if (data != null) {
          payment = List<Datum>.from(
            data["data"].map((x) => Datum.fromJson(x)),
          );
          statusRequest = StatusRequest.success;
        } else {
          statusRequest = StatusRequest.failure;
          message = 'حدث خطأ';
          payment = [];

          Get.snackbar(
            'خطأ',
            message,
            snackPosition: SnackPosition.TOP,
          ); // عرض رسالة الخطأ
        }
        update();
      },
    );
  }

  void checkPayment(int index) {
    if (index == 0) {
      Get.dialog(
        const CustomDialog(
          isPayElectric: true,
          isBank: false,
          isFodafonAndAnste: false,
        ),
      );
    } else if (index == 1 || index == 2) {
      Get.dialog(
        CustomDialog(
          isPayElectric: false,
          isBank: false,
          isFodafonAndAnste: true,
        ),
      );
    } else {
      Get.dialog(
        CustomDialog(
          isPayElectric: false,
          isBank: true,
          isFodafonAndAnste: false,
        ),
      );
    }
  }

  @override
  void onInit() {
    getOffers();
    getPayment();
    // TODO: implement onInit
    super.onInit();
  }
}
 */