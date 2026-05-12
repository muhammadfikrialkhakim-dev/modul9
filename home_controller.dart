import 'package:flutter_crud_api/app/data/post_model.dart';
import 'package:flutter_crud_api/app/routes/app_pages.dart';
import 'package:flutter_crud_api/app/service/post_api.dart';
import 'package:flutter_crud_api/app/widgets/custom_alert._dialog.dart';
import 'package:flutter_crud_api/app/widgets/login.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class HomeController extends GetxController {
  PostListModel? posts;
  final box = GetStorage();
  bool homeScreen = false;

  loadPost() async {
    homeScreen = false;
    update();
    showLoading();
    posts = await PostApi().loadPostAPI();
    update();
    stopLoading();
    if (posts?.status == 200) {
    } else if (posts!.status == 204) {
      print("Empty");
    } else if (posts!.status == 404) {
      homeScreen = true;
      update();
    } else if (posts!.status == 401) {
    } else {
      print("someting wrong 400");
    }
  }

  logout() async {
    CustomAlertDialog.showPresenceAlert(
      title: "Logout System",
      message: "Apakah anda yakin akan logout dari sistem ?",
      onCancel: () => Get.back(),
      onConfirm: () async {
        Get.back();
        Get.back();
        try {
          box.remove("token");
          box.remove("name");
          box.remove("email");
          update();
          await Get.offAllNamed(Routes.LOGIN);
        } catch (e) {}
      },
    );
  }
}
