import 'package:get/get.dart';
import 'package:lokta/view/auth/authentication/view/authentication_screen.dart';
import 'package:lokta/view/bottom%20nav%20bar/view/bottom_nav_bar_screen.dart';

import '../../../core/constant/const_data.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();


 var token=ConstData.token;
 var id=ConstData.userid;
    print('--------------------');
  
      print('---------$token-----------');
      print('---------$id-----------');

    Future.delayed(const Duration(seconds: 3), () {
       if (token == '' ) {
        Get.off(AuthenticationScreen());
      } else {
        Get.off(NavBottomBarScreen());
      }
    }); 
  }
}
