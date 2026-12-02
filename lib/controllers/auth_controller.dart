import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_app_2/configs/api.dart';

class AuthController extends GetxController {

  var isLoading = false.obs;
  var user = {}.obs;

  Future<bool> login(String admissionNumber, String password) async {
    isLoading.value = true;
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/login.php"),
        body: {"admission_number": admissionNumber, "password": password},
      );

      if (response.statusCode != 200) {
        Get.snackbar("Server error", "Error occurred while logging in");
        return false;
      }

      final data = jsonDecode(response.body);
      if (data["code"] == 1) {
        user.value = data["userdetails"][0];
        return true;
      } else {
        Get.snackbar("Login failed", data["message"] ?? "Try again");
        return false;
      }
    } catch (e) {
      Get.snackbar("Error", "Could not reach the server. Is XAMPP running?");
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> register({
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String admissionNumber,
    required String password,
  }) async {
    isLoading.value = true;
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/register.php"),
        body: {
          "first_name": firstName,
          "last_name": lastName,
          "email": email,
          "phone_number": phone,
          "admission_number": admissionNumber,
          "password": password,
        },
      );

      if (response.statusCode != 200) {
        Get.snackbar("Server error", "Error occurred while registering");
        return false;
      }

      final data = jsonDecode(response.body);
      if (data["code"] == 1) {
        return true;
      } else {
        Get.snackbar("Registration failed", data["message"] ?? "Try again");
        return false;
      }
    } catch (e) {
      Get.snackbar("Error", "Could not reach the server. Is XAMPP running?");
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}

final authController = Get.put(AuthController());
