import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lokta/view/widgets/custom%20snack%20bar/custom_snack_bar.dart';
import 'dart:io';
import '../../../core/class/crud.dart';
import '../../../core/class/helper_functions.dart';
import '../../../core/class/status_request.dart';
import '../../../core/constant/api_links.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import '../../../core/sevices/key_shred_perfernces.dart';
import '../../../core/sevices/sevices.dart';
import 'profile_controller.dart';
import 'package:http/http.dart' as http;

class EditProfileController extends GetxController {
  String message = '';
  bool NoInternet = true;
  void onInit() {
    super.onInit();
    isCheck(); 
  }

  isCheck() async {
    NoInternet = !await HelperFunctions.checkInternet(); //   
    update(); 
  }

  TextEditingController name = TextEditingController();
  final GlobalKey<FormState> keyForm = GlobalKey<FormState>();
  StatusRequest statusRequest = StatusRequest.none;
  Crud crud = Crud();

  Future<dynamic> updateProfileModel(Map<String, dynamic> data) async {
    var response = await crud.postDataUser(
      '${ApiLinks.updateProfile}',
      data,
      ApiLinks().getHeaderWithToken(),
      true,
    );

    return response.fold((l) => l, (r) => r);
  }
  Future<XFile> compressImage(File file) async {
    final filePath = file.absolute.path;
    final lastIndex = filePath.lastIndexOf(RegExp(r'.jp'));
    final splitted = filePath.substring(0, lastIndex);
    final outPath = "${splitted}_compressed.jpg";

    final XFile? result = await FlutterImageCompress.compressAndGetFile(
      filePath,
      outPath,
      quality: 70,
    );

    if (result == null) {
      return XFile(filePath);
    }
    return result;
  }
  
  updateprofile() async {
    if (keyForm.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();

      var response = await updateProfileModel({
        '_method': 'PUT',
        'name': name.text,
      });

      if (response == StatusRequest.success) {
        Get.snackbar('نجاح', ' تم تحديث الاسم بنجاح ');
        statusRequest = StatusRequest.success;
        ProfileController profileController = Get.find<ProfileController>();
        profileController.name.value = name.text;
        message = 'تم تحديث الاسم بنجاح';
        update();
        Get.back();
      } else if (response is String) {
        Get.snackbar('خطأ', response);

        statusRequest = StatusRequest.failure;
        message = 'حدث خطأ';
        update();
      } else {
        Get.snackbar('خطأ', ' حدث خطأ غير متوقع ');
        statusRequest = StatusRequest.failure;
        message = 'حدث خطأ غير متوقع';
        update();
      }
      name.clear();

      update();
    } else {
      Get.snackbar('خطا', ' ');
      name.clear();
    }
    CustomSnackBar(message, true);
  }
  // image picker

  File? selectedImage;
  final ImagePicker picker = ImagePicker();

  Future<void> pickImage(ImageSource source) async {
    try {
      final XFile? image = await picker.pickImage(source:source);
      if (image != null) {
          File file = File(image.path);

        if (source == ImageSource.camera) {
          final XFile? compressedXFile = await compressImage(file);
          if (compressedXFile != null) {
            file = File(compressedXFile.path);
          }
        }
        selectedImage = File(image.path);

          
        await postImage(selectedImage!);

        //  CustomSnackBar('Image uploaded successfully', true);
      } else {
        Get.snackbar('Error', 'No image selected');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to pick image: $e');
    }
  }

  Future<void> postImage(File imageFile) async {
    statusRequest = StatusRequest.loading;
    update();
    try {
      var uri = Uri.parse(ApiLinks.postImage);
      var request = http.MultipartRequest("POST", uri);

      
      request.headers.addAll(ApiLinks().getHeaderWithToken());

      
      var multipartFile = await http.MultipartFile.fromPath(
        'files',
        imageFile.path,
      );
      request.files.add(multipartFile);

      // ✅ إرسال الطلب
      var response = await request.send();

      // ✅ قراءة الاستجابة
      var responseData = await response.stream.bytesToString();
      print("🔴 Response Data: $responseData");
      print("🔴 Status Code: ${response.statusCode}");

      if (response.statusCode == 200) {
        var decodeResponse = json.decode(responseData);
        if (decodeResponse['urls'] != null &&
            decodeResponse['urls'].isNotEmpty) {
          var imageUrl = decodeResponse['urls'][0];
          await MyServices.saveValue(
            SharedPreferencesKey.image,
            imageUrl.toString(),
          );
          MyServices().setConstImage();
          ProfileController profileController = Get.find<ProfileController>();
          profileController.image.value = imageUrl.toString();
          statusRequest = StatusRequest.success;
          CustomSnackBar('الصورة تم رفعها بنجاح!', true);
          print("✅ الصورة تم رفعها بنجاح!");
          update();
        } else {
          statusRequest = StatusRequest.failure;

          CustomSnackBar('لم يتم العثور على رابط الصورة في الاستجابة!', true);
          update();
          print("❌ لم يتم العثور على رابط الصورة في الاستجابة!");
        }
      } else {
        statusRequest = StatusRequest.failure;
        update();
        CustomSnackBar(
          ' فشل في رفع الصورة! رمز الحالة: ${response.statusCode}',
          true,
        );
        print("❌ فشل في رفع الصورة! رمز الحالة: ${response.statusCode}");
      }
    } catch (e) {
      statusRequest = StatusRequest.failure;
      update();
      print("❌ خطأ أثناء رفع الصورة: $e");
    }
  }
  void dialogimage() {
   Get.dialog(
    Center(
      child: Material(
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: Container(
          width: 250.w,
          padding: const EdgeInsets.all(20),
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
               Text(
                'اختر مصدر الصورة',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // الكاميرا
                  GestureDetector(
                    onTap: () {
                      Get.back();
                      pickImage(ImageSource.camera);
                    },
                    child:const Column(
                      children: const [
                        Icon(Icons.camera_alt, size: 40, color: Colors.blue),
                        SizedBox(height: 8),
                        Text('الكاميرا'),
                      ],
                    ),
                  ),
                  // المعرض
                  GestureDetector(
                    onTap: () {
                      Get.back();
                      pickImage( ImageSource.gallery);
                    },
                    child:const Column(
                      children: const [
                        Icon(Iconsax.gallery, size: 40, color: Colors.green),
                        SizedBox(height: 8),
                        Text('المعرض'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () => Get.back(),
                child: const Text('إلغاء'),
              )
            ],
          ),
        ),
      ),
    ),
    barrierDismissible: true,
  );
}
}
