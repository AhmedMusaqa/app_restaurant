import 'package:get/get.dart';
import 'package:res_app/features/profile/logic/profile_service.dart';
import '../data/models/user_model.dart';

class ProfileController extends GetxController {
  final ProfileService _service = ProfileService();

  var isLoading = true.obs;
  var user = Rxn<UserModel>();

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    try {
      isLoading.value = true;

      final result = await _service.getProfile();

      user.value = result;
    } catch (e) {
      Get.snackbar("Error", "فشل تحميل البيانات");
    } finally {
      isLoading.value = false;
    }
  }
}