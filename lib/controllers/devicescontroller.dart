import 'dart:convert';

import 'package:flutter_app_2/controllers/auth_controller.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class DevicesController extends GetxController {
  var devices = [].obs;
  var isLoading = true.obs;
  var errorMessage = "".obs;
  var lastDeviceId = 0.obs;

  Future<void> getDevices() async {
    final response = await http.post(
      Uri.parse(
        "http://localhost/smart_library/devices.php?user_id=${authController.user['id']}",
      ),
    );
    if (response.statusCode == 200) {
      var responseData = json.decode(response.body);
      devices.value = responseData['devices'];
      isLoading.value = false;
    } else {
      errorMessage.value = "Failed to load devices";
      isLoading.value = false;
    }
  }

  Future<String> addDevice(String name, String serial) async {
    lastDeviceId.value = 0;
    try {
      final response = await http
          .post(
            Uri.parse("http://localhost/smart_library/add_device.php"),
            body: {
              "user_id": authController.user['id'].toString(),
              "device_name": name,
              "serial_number": serial,
            },
          )
          .timeout(const Duration(seconds: 10));
      var data = json.decode(response.body);
      if (data['code'] == 1) {
        lastDeviceId.value = int.tryParse(data['device_id'].toString()) ?? 0;
        try {
          await getDevices();
        } catch (e) {}
      }
      return data['message'];
    } catch (e) {
      return "Could not save the device, please try again";
    }
  }

  Future<String> deleteDevice(dynamic id) async {
    final response = await http.post(
      Uri.parse("http://localhost/smart_library/delete_device.php"),
      body: {
        "id": id.toString(),
        "user_id": authController.user['id'].toString(),
      },
    );
    var data = json.decode(response.body);
    if (data['code'] == 1) {
      await getDevices();
    }
    return data['message'];
  }
}
