import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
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
import 'package:lokta/data/model/offers_model.dart';
import 'package:lokta/data/model/pyment_model.dart';
import 'package:lokta/view/my%20products/controller/show_my_products_controller.dart';
import 'package:lokta/view/my%20products/widgets/custom_dialog.dart';
import 'package:lokta/view/widgets/custom%20snack%20bar/custom_snack_bar.dart';

class AddProductController extends GetxController {
  StatusRequest statusRequest = StatusRequest.loading;
  StatusRequest statusRequestAddProduct = StatusRequest.none;
  StatusRequest statusRequestBrands = StatusRequest.none;
  TextEditingController name = TextEditingController();
  TextEditingController desc = TextEditingController();
  TextEditingController price = TextEditingController();
  List<OffersModel> offers = [];
  String messagea = '';
  //String selectOffer = 'normal';
  String selectPayment = '';
  List<Datum> payment = [];
  OffersModel? selectoffer;
  Datum? selectpayment;
  GlobalKey key = GlobalKey();
  String message = '';
  CategoryModel? selectedCategory;
  List<CategoryModel> categories = [];
  Brand? selectedBrand;
  List<Brand> brands = [];
  int? brandId;
  int? categoryId;
  String? selectedCity;
  CurrencyModel? selectedcurrency;
  final ImagePicker picker = ImagePicker();
  Rx<File?> imageFile = Rx<File?>(null);
  File? selectedImage1;
  File? selectedImage2;
  Map<String, TextEditingController> controllers = {};
  RxMap<String, File> imageInputs = <String, File>{}.obs;
  List<File> selectedImages = [];
  Map<String, File> paymentImageInputs = {};
  Map<String, TextEditingController> paymentTextControllers = {};
  @override
  void onInit() {
    getCategories();
    getOffers();
    getPayment();
    controllers['name'] = TextEditingController();
    controllers['phone'] = TextEditingController();
    controllers['number'] = TextEditingController();
    controllers['text'] = TextEditingController();
    //  getBrands();
    super.onInit();
  }

  // select values
  void setSelectedCategory(CategoryModel? category) {
    selectedCategory = category;
    for (var c in categories) {
      if (c.title == selectedCategory) {
        categoryId == c.id;
        break;
      }
      getBrands(category!.id);
    }

    update();
  }

  void setSelectedBrand(Brand? brand) {
    selectedBrand = brand;
    for (var b in brands) {
      if (b.name == selectedBrand) {
        brandId == b.id;
        break;
      }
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

  void setSelectedOffer(OffersModel? offer) {
    selectoffer = offer;
    update();
  }

  void setSelectedPayment(Datum? payment) {
    selectpayment = payment;
    update();
  }

  // get values from api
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
          Get.snackbar(
            'Error',
            message,
            snackPosition: SnackPosition.TOP,
          ); // عرض رسالة الخطأ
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

  // دالة اختيار صورة مع ضغط الصورة فقط لو مصدرها الكاميرا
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

  // دالة اختيار صورة مع ضغط الصورة لو مصدرها الكاميرا، لإدخال الصور الخاصة بالدفع
  Future<void> pickImageInput(String key, ImageSource source) async {
    try {
      final XFile? picked = await ImagePicker().pickImage(source: source);
      if (picked != null) {
        File file = File(picked.path);

        if (source == ImageSource.camera) {
          final XFile? compressedXFile = await compressImage(file);
          if (compressedXFile != null) {
            file = File(compressedXFile.path);
          }
        }

        imageInputs[key] = file;
        imageFile.value = file;
        update();
      } else {
        Get.snackbar('تنبيه', 'لم يتم اختيار صورة');
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل في اختيار الصورة: $e');
    }
  }

  Future<void> postProduct() async {
    statusRequestAddProduct = StatusRequest.loading;
    update();

    try {
      // التحقق من الصور
      if (selectedImage1 == null) {
        Get.snackbar('خطأ', 'يرجى تحميل الصورة الأولى');
        statusRequestAddProduct = StatusRequest.failure;
        update();
        return;
      }

      // التحقق من النصوص
      if (name.text.isEmpty || desc.text.isEmpty || price.text.isEmpty) {
        Get.snackbar('خطأ', 'يرجى ملء جميع الحقول');
        statusRequestAddProduct = StatusRequest.failure;
        update();
        return;
      }

      if (selectedCity == null) {
        Get.snackbar('خطأ', 'يرجى اختيار المدينة');
        statusRequestAddProduct = StatusRequest.failure;
        update();
        return;
      }

      if (selectedcurrency == null) {
        Get.snackbar('خطأ', 'يرجى اختيار العملة');
        statusRequestAddProduct = StatusRequest.failure;
        update();
        return;
      }

      var uri = Uri.parse(ApiLinks.addProduct);
      var request = http.MultipartRequest("POST", uri);
      request.headers.addAll(ApiLinks().getHeaderWithToken());

      // الحقول العامة
      request.fields['title'] = name.text;
      request.fields['description'] = desc.text;
      request.fields['price'] = price.text;
      request.fields['currency'] = '${selectedcurrency?.type}';
      request.fields['city'] = selectedCity!;
      request.fields['brand_id'] = '${selectedBrand?.id}';
      request.fields['sub__category_id'] =
          selectedCategory?.id.toString() ?? '';
      request.fields['offer_id'] = selectoffer!.id.toString();

      if (selectoffer?.title == 'عرض مجاني مؤقت') {
        request.fields['paymentway_id'] = '1'; // ثابت للعروض المجانية
      } else {
        request.fields['paymentway_id'] = selectpayment!.id.toString();
      }

      // الصور
      request.files.add(
        await http.MultipartFile.fromPath('images[]', selectedImage1!.path),
      );
      if (selectedImage2 != null) {
        request.files.add(
          await http.MultipartFile.fromPath('images[]', selectedImage2!.path),
        );
      }

      if (selectoffer?.title != 'عرض مجاني مؤقت') {
        if (selectpayment != null &&
            selectpayment!.paymentwayInput.isNotEmpty) {
          for (var input in selectpayment!.paymentwayInput) {
            String key = input.name;
            String type = input.type.toLowerCase();

            if (type == '2') {
              File? file = imageInputs[key];
              if (file != null) {
                request.files.add(
                  await http.MultipartFile.fromPath(
                    'payment_inputs[$key]',
                    file.path,
                  ),
                );
              } else {
                Get.snackbar('خطأ', 'يرجى تحميل صورة لـ $key');
                statusRequestAddProduct = StatusRequest.failure;
                update();
                return;
              }
            } else {
              String? value = controllers[key]?.text;
              if (value != null && value.isNotEmpty) {
                request.fields['payment_inputs[$key]'] = value;
              } else {
                Get.snackbar('خطأ', 'يرجى إدخال $key');
                statusRequestAddProduct = StatusRequest.failure;
                update();
                return;
              }
            }
          }
        } else {
          Get.snackbar('خطأ', 'يرجى اختيار طريقة دفع ومدخلاتها');
          statusRequestAddProduct = StatusRequest.failure;
          update();
          return;
        }
      }

      // إرسال الطلب
      var response = await request.send();
      var responseData = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        var decodeResponse = json.decode(responseData);
        if (decodeResponse['data']['images'] != null) {
          // CustomSnackBar('تم رفع المنتج بنجاح', true);

          // تصفير جميع القيم
          name.clear();
          desc.clear();
          price.clear();
          selectedCity = null;
          selectedcurrency = null;
          selectedBrand = null;
          selectedCategory = null;
          selectoffer = null;
          selectpayment = null;
          selectedImage1 = null;
          selectedImage2 = null;
          imageInputs.clear();
          controllers.forEach((key, controller) => controller.clear());

          statusRequestAddProduct = StatusRequest.success;
          CustomSnackBar('تم رفع المنتج بنجاح', true);
          // تحديث المنتجات والعودة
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
          CustomSnackBar('لم يتم العثور على روابط الصور في الاستجابة!', false);
          statusRequestAddProduct = StatusRequest.failure;
        }
      } else {
        print("RESPONSE BODY: $responseData");
        CustomSnackBar(
          'فشل في رفع المنتج! رمز الحالة: ${response.statusCode}',
          false,
        );
        statusRequestAddProduct = StatusRequest.failure;
      }
    } catch (e) {
      print(e);
      Get.snackbar('خطأ', 'حدث خطأ أثناء رفع المنتج: $e');
      statusRequestAddProduct = StatusRequest.failure;
    }

    update();
  }

  void checkPayment(int index) {
    selectpayment = payment[index];
    Get.dialog(const CustomDialog());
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

  //dialog image paynent
  void dialogimage_paynent(String key) {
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
                        pickImageInput(key, ImageSource.camera);
                      },
                      child: const Column(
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
                        pickImageInput(key, ImageSource.gallery);
                      },
                      child: const Column(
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
                ),
              ],
            ),
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }
}
