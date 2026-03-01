import 'package:get/get.dart';
import 'package:lokta/core/class/helper_functions.dart';
import 'package:lokta/core/constant/const_data.dart';

class ProfileController extends GetxController {
  //String name =ConstData.nameUser;
  var email=ConstData.emailUser.obs;
  var name=ConstData.nameUser.obs;
  var image=ConstData.image.obs;
   bool NoInternet = true;
 void onInit() {
    super.onInit();
    isCheck(); // استدعاء الدالة عند بدء التشغيل
  }

  isCheck() async {
    NoInternet = !await HelperFunctions.checkInternet(); // تحديث حالة الاتصال
    update(); // تحديث الحالة
  }
 }