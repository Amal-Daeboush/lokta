import 'package:get/get.dart';
import 'package:lokta/data/model/possible_chat_user.dart';

import '../../../core/class/crud.dart';
import '../../../core/class/status_request.dart';
import '../../../core/constant/api_links.dart';
import '../../widgets/custom snack bar/custom_snack_bar.dart';

class DetailsController extends GetxController {
  final int ownerId;
  int activeIndex = 0;
  bool isSearchActive = false;
  StatusRequest statusRequest = StatusRequest.loading;
  String message = '';
  PossibleChatUserModel? possibleChatUserModel;

  DetailsController({required this.ownerId});
  void setActiveIndex(int index) {
    activeIndex = index;

    update(); // Notify the listeners to rebuild
  }

  @override
  onInit() {
    getPossibleChat();
    super.onInit();
  }

  getPossibleChat() async {
    statusRequest = StatusRequest.loading;
    update();

    Crud crud = Crud();
    var response = await crud.getData(
        '${ApiLinks.new_chat}/$ownerId', ApiLinks().getHeaderWithToken());

    response.fold(
      (failure) {
        if (failure == StatusRequest.offlineFailure) {
          statusRequest = StatusRequest.offlineFailure;
          message = 'تحقق من الاتصال بالانترنت';
          CustomSnackBar(message, true);
        } else {
          statusRequest = StatusRequest.failure;
          message = 'حدث خطأ';
        }
        CustomSnackBar(message, true);

        update();
      },
      (data) {
        print("Response data: $data");

        if (data != null && data is Map<String, dynamic>) {
          possibleChatUserModel = PossibleChatUserModel.fromJson(data);

          print(possibleChatUserModel);
          statusRequest = StatusRequest.success;
        } else {
          statusRequest = StatusRequest.failure;
          message = 'حدث خطأ';
          print("Invalid data structure or 'data' key is missing");
          possibleChatUserModel = null;
        }

        update();
      },
    );
  }
}
