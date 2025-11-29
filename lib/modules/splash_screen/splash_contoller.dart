import'package:get/get.dart';
import 'package:locate_your_dentist/api/api.dart';
import 'package:locate_your_dentist/common_widgets/common_widget_all.dart';

class SplashController extends GetxController{
  @override
  void onInit(){
   super.onInit();
   checkToken();
  }
  void checkToken()async{
    await Future.delayed(const Duration(seconds: 4));
    String? token = await Api.userInfo.read('token');
    if (token == null || token.isEmpty) {
      Get.toNamed('/loginPage');
    } else {
      String? userType = await Api.userInfo.read('userType');
      Get.toNamed('/${pageUserType(userType ?? '')}');
    }
  }
}
