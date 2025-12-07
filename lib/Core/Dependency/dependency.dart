
import 'package:get/get.dart';
import '../../View/Screen/CreateAccount/CreateAccountControllrt/create_account_controller.dart';
import '../../View/Screen/LoginScreen/LoginController.dart';


class DependencyInjection extends Bindings{
  @override
  void dependencies() {

    ///================ Auth Controller =================

     Get.lazyPut(() =>LoginController(), fenix: true);
     Get.lazyPut(() =>CreateAccountController(), fenix: true);

  }
}