
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class UserController extends GetxController {
  final GetStorage box = GetStorage();

  final RxMap<String, dynamic> userData =
      <String, dynamic>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  // Load User Information
  void loadUserData() {
    final data = box.read('user_data');

    if (data != null) {
      userData.assignAll(
        Map<String, dynamic>.from(data),
      );
    }
  }

  // Save User Information
  Future<void> saveUserData({
    required String firstName,
    required String lastName,
    required String gmail,
    required String address,
  }) async {
    final data = {
      'first_name': firstName,
      'last_name': lastName,
      'gmail': gmail,
      'address': address,
    };

    await box.write('user_data', data);
    userData.assignAll(data);

    print('Saved User: $data');
  }

  // Get User Information
  String get firstName =>
      userData['first_name']?.toString() ?? '';

  String get lastName =>
      userData['last_name']?.toString() ?? '';

  String get gmail =>
      userData['gmail']?.toString() ?? '';

  String get address =>
      userData['address']?.toString() ?? '';

  // Clear User Information
  Future<void> clearUserData() async {
    await box.remove('user_data');
    userData.clear();
  }
}
