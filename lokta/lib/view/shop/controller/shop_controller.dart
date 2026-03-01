import 'package:get/get.dart';
import 'package:lokta/data/model/product_model.dart';
import '../../../core/class/crud.dart';
import '../../../core/class/status_request.dart';
import '../../../core/constant/api_links.dart';
import '../../widgets/custom snack bar/custom_snack_bar.dart';

class ShopController extends GetxController {
  final int id;
  StatusRequest statusRequest = StatusRequest.success;

  List<ProductModel> product = [];
  String message = '';
  ShopController({required this.id});

  @override
  void onInit() {
   getProductes();
    super.onInit();
  }

  Future<dynamic> getProductes() async {
    statusRequest = StatusRequest.loading;
    update();

    Crud crud = Crud();
    var response =
        await crud.getData('${ApiLinks.product}/$id', ApiLinks().getHeader());

    response.fold(
      (failure) {
        if (failure == StatusRequest.offlineFailure) {
          statusRequest = StatusRequest.offlineFailure;
          message = 'Check your internet and try again';
        } else {
          statusRequest = StatusRequest.failure;
          message = 'happened  error';
        }
        CustomSnackBar(message, true);

        update();
      },
      (data) {
        print("Response data: $data");

        if (data != null && data is List) {
          product = data.map((item) {
            return ProductModel.fromJson(
                item); // قم بتحويل كل عنصر إلى كائن Category
          }).toList();
          print(product);
          statusRequest = StatusRequest.success;
        } else {
          statusRequest = StatusRequest.failure;
          message='Invalid data structure or data key is missing';
          print("Invalid data structure or 'data' key is missing");
          product = [];
        }

        update();
      },
    );
  }
}
