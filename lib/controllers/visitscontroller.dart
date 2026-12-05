import 'dart:convert';

import 'package:flutter_app_2/controllers/auth_controller.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class VisitsController extends GetxController {
  var visits = [].obs;
  var isLoading = true.obs;
  var errorMessage = "".obs;

  Future<void> getVisits() async {
    try {
      final response = await http.post(
        Uri.parse(
          "http://localhost/smart_library/visits.php?user_id=${authController.user['id']}",
        ),
      );
      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);
        visits.value = responseData['visits'];
      } else {
        errorMessage.value = "Failed to load visits";
      }
    } catch (e) {
      errorMessage.value = "Failed to load visits";
    }
    isLoading.value = false;
  }

  Future<Map> checkIn(dynamic deviceId) async {
    try {
      final response = await http.post(
        Uri.parse("http://localhost/smart_library/check_in.php"),
        body: {
          "user_id": authController.user['id'].toString(),
          "device_id": deviceId == null ? "" : deviceId.toString(),
        },
      );
      return json.decode(response.body) as Map;
    } catch (e) {
      return {"code": 0, "message": "Could not reach the server"};
    }
  }

  Future<Map> checkOut(dynamic visitId) async {
    try {
      final response = await http.post(
        Uri.parse("http://localhost/smart_library/check_out.php"),
        body: {
          "visit_id": visitId.toString(),
          "user_id": authController.user['id'].toString(),
        },
      );
      return json.decode(response.body) as Map;
    } catch (e) {
      return {"code": 0, "message": "Could not reach the server"};
    }
  }
}
