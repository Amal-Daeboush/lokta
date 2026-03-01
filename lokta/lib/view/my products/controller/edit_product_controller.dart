import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lokta/core/class/crud.dart';
import 'package:lokta/core/class/status_request.dart';
import 'package:lokta/core/constant/api_links.dart';
import 'package:lokta/data/model/brand_model.dart';
import 'package:lokta/data/model/category_model.dart';
import 'package:lokta/data/model/currency_model.dart';
import 'package:lokta/data/model/my_product_model.dart';
import 'package:lokta/view/my%20products/controller/show_my_products_controller.dart';
import 'package:lokta/view/widgets/custom%20snack%20bar/custom_snack_bar.dart'
    show CustomSnackBar;

class EditProductController extends GetxController {
  StatusRequest statusRequest = StatusRequest.loading;
  StatusRequest statusRequestEdit = StatusRequest.none;
  TextEditingController name = TextEditingController();
  TextEditingController desc = TextEditingController();
  TextEditingController price = TextEditingController();

  StatusRequest statusRequestBrands = StatusRequest.none;
  GlobalKey key = GlobalKey();
  String message = '';
  CategoryModel? selectedCategory;
  List<CategoryModel> categories = [];
  Brand? selectedBrand;
  List<Brand> brands = [];
  final ImagePicker picker = ImagePicker();
  File? selectedImage1;
  File? selectedImage2;
  int? brandId;
  int? categoryId;
  String? selectedCity;
  CurrencyModel? selectedcurrency;

  Map<String, TextEditingController> controllers = {};
  RxMap<String, File> imageInputs = <String, File>{}.obs;
  List<File> selectedImages = [];
  Map<String, File> paymentImageInputs = {};
  Map<String, TextEditingController> paymentTextControllers = {};
  final MyProductModel product;

  EditProductController({required this.product});
  @override
  void onInit() {
    name.text = product.title;
    desc.text = product.description;
    price.text = product.price.toString();

    getCategories();
    super.onInit();
  }

  Future<dynamic> getCategories() async {
    statusRequest = StatusRequest.loading;
    update();

    Crud crud = Crud();
    var response = await crud.getData(
      ApiLinks.getCategory,
      ApiLinks().getHeader(),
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
          Get.snackbar('Error', message, snackPosition: SnackPosition.TOP);
        }
        update();
      },
      (data) {
        if (data != null && data is List) {
          categories =
              data.map((item) {
                return CategoryModel.fromJson(item);
              }).toList();
          //    filteredCategories = categoriesApi; // عند البداية لا يوجد فلترة
          statusRequest = StatusRequest.success;
        } else {
          statusRequest = StatusRequest.failure;
          message = 'حدث خطأ';
          categories = [];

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

  Future<dynamic> getBrands(int id) async {
    statusRequestBrands = StatusRequest.loading;
    update();

    Crud crud = Crud();
    var response = await crud.getData(
      '${ApiLinks.getbrands}/$id',
      ApiLinks().getHeader(),
    );

    response.fold(
      (failure) {
        if (failure == StatusRequest.offlineFailure) {
          statusRequestBrands = StatusRequest.offlineFailure;
          message = 'تحقق من الاتصال بالانترنت';
          Get.snackbar(
            'Error',
            message,
            snackPosition: SnackPosition.TOP,
          ); // عرض رسالة الخطأ
        } else {
          statusRequestBrands = StatusRequest.failure;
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
        if (data != null && data['brands'] is List) {
          brands = List<Brand>.from(
            data["brands"].map((x) => Brand.fromJson(x)),
          );
          statusRequestBrands = StatusRequest.success;
        } else {
          statusRequestBrands = StatusRequest.failure;
          message = 'حدث خطأ';
          brands = [];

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

  void setSelectedCategory(CategoryModel? category) {
    selectedCategory = category;
    if (category != null) {
      categoryId = category.id;
      getBrands(category.id);
    }
    update();
  }

  void setSelectedBrand(Brand? brand) {
    selectedBrand = brand;
    if (brand != null) {
      brandId = brand.id;
    }
    update();
  }

  void setSelectedCity(String? city) {
    selectedCity = city;
    update();
  }

  void setSelectedCurrency(CurrencyModel? currency) {
    selectedcurrency = currency;
    update();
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
  
 Future<void> pickImage(int imageNumber, {required bool fromCamera}) async {
    try {
      final XFile? image = await picker.pickImage(
        source: fromCamera ? ImageSource.camera : ImageSource.gallery,
      );
      if (image != null) {
        File file = File(image.path);

        if (fromCamera) {
          final XFile? compressedXFile = await compressImage(file);
          if (compressedXFile != null) {
            file = File(
              compressedXFile.path,
            ); // استخدم الصورة المضغوطة بدل الأصلية
          }
        }

        if (imageNumber == 1) {
          selectedImage1 = file;
        } else {
          selectedImage2 = file;
        }
        update();
      } else {
        Get.snackbar('خطأ', 'لم يتم اختيار صورة');
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل في اختيار الصورة: $e');
    }
  }

  Future<void> EditProduct(List<File?> imageFiles) async {
    if (name.text.isEmpty ||
        desc.text.isEmpty ||
        price.text.isEmpty ||
        selectedImage1 == null ||
        selectedCategory == null ||
        selectedBrand == null ||
        selectedCity == null ||
        selectedcurrency == null) {
      Get.snackbar(
        'خطأ',
        'يرجى تعبئة جميع الحقول واختيار صورة واحدة على الأقل',
      );
      return;
    }

    statusRequestEdit = StatusRequest.loading;
    update();

    try {
      var uri = Uri.parse(
        '${ApiLinks.addProduct}/${product.id}',
      ); // تأكد من أنه رابط PUT
      var request = http.MultipartRequest("POST", uri);
      request.headers.addAll(ApiLinks().getHeaderWithToken());

      // أضف الصور إذا لم تكن null
      for (var file in imageFiles) {
        if (file != null) {
          var multipartFile = await http.MultipartFile.fromPath(
            'images[]',
            file.path,
          );
          request.files.add(multipartFile);
        }
      }

      request.fields['title'] = name.text;
      request.fields['description'] = desc.text;
      request.fields['price'] = price.text;
      request.fields['currency'] = selectedcurrency!.type;
      request.fields['sub__category_id'] = selectedCategory!.id.toString();
      request.fields['brand_id'] = selectedBrand!.id.toString();
      request.fields['city'] = selectedCity!;

      var response = await request.send();
      var responseData = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        //    var decodeResponse = json.decode(responseData);
        CustomSnackBar('تم تعديل المنتج بنجاح', true);
        statusRequestEdit = StatusRequest.success;
        update();

        try {
          ShowMyProductsController controller = Get.find();
          await controller.getproducts();

          Get.back();
        } catch (e) {
          print("❌ خطأ أثناء تحديث المنتجات: $e");
          // CustomSnackBar(' خطأ أثناء تحديث المنتجات: $e', true);
          Get.back();
        }
      } else {
        print(responseData);
        CustomSnackBar(
          'فشل في تعديل المنتج! رمز الحالة: ${response.statusCode}',
          true,
        );
        statusRequestEdit = StatusRequest.failure;
      }
    } catch (e) {
      print("❌ خطأ: $e");
      statusRequestEdit = StatusRequest.failure;
      CustomSnackBar('حدث خطأ أثناء تعديل المنتج', true);
    }

    update();
  }

  //DIALOG CHOSSE CAMERA OR GALLERY
  void showImageSourceDialog({
    required BuildContext context,
    required int imageNumber,
  }) {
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
                        pickImage(imageNumber, fromCamera: true);
                      },
                      child: Column(
                        children: [
                          Icon(
                            Icons.camera_alt,
                            size: 30.sp,
                            color: Colors.blue,
                          ),
                          SizedBox(height: 8.h),
                          const Text('الكاميرا'),
                        ],
                      ),
                    ),
                    // المعرض
                    GestureDetector(
                      onTap: () {
                        Get.back();
                        pickImage(imageNumber, fromCamera: false);
                      },
                      child: Column(
                        children: [
                          Icon(
                            Iconsax.gallery,
                            size: 30.sp,
                            color: Colors.green,
                          ),
                          SizedBox(height: 8.h),
                          Text('المعرض'),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
              ],
            ),
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }
}
