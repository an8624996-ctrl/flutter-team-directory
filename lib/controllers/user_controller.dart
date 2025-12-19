import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/user_model.dart';

class UserController extends GetxController {
  var isLoading = true.obs;
  var userList = <UserModel>[].obs;

  @override
  void onInit() {
    fetchUsers();
    super.onInit();
  }

  Future<void> fetchUsers() async {
    try {
      isLoading(true);
      final response = await http.get(Uri.parse('https://randomuser.me/api/?results=20'));

      if (response.statusCode == 200) {
        var data = json.decode(response.body);
        var results = data['results'] as List;
        userList.assignAll(results.map((e) => UserModel.fromJson(e)).toList());
      } else {
        Get.snackbar("Error", "Server returned: ${response.statusCode}");
      }
    } catch (e) {
      Get.snackbar("Connection Error", "Please check your internet");
    } finally {
      isLoading(false);
    }
  }
}