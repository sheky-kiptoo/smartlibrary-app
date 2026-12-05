import 'package:flutter/material.dart';
import 'package:flutter_app_2/configs/app_button.dart';
import 'package:flutter_app_2/configs/colors.dart';
import 'package:flutter_app_2/controllers/homecontroller.dart';
import 'package:flutter_app_2/views/devices.dart';
import 'package:flutter_app_2/views/login.dart';
import 'package:flutter_app_2/views/visithistory.dart';
import 'package:get/get.dart';
import 'package:flutter_app_2/views/dashboard.dart';
import 'package:flutter_app_2/views/checkin.dart';

class LogoutScreen extends StatelessWidget {
  const LogoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Log Out"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout, size: 80, color: primaryColor),
            SizedBox(height: 15),
            Text(
              "Are you sure you want to log out?",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
            SizedBox(height: 25),
            AppButton(
              text: "Log Out",
              onPressed: () {
                visitsController.visits.clear();
                visitsController.isLoading.value = true;
                devicesController.devices.clear();
                devicesController.isLoading.value = true;
                usernameController.clear();
                passwordController.clear();
                hideLoginPassword.value = true;
                isCheckedIn.value = false;
                currentVisitId.value = 0;
                checkInTime.value = "";
                selectedDevice.value = "";
                checkInStep.value = 0;
                Get.find<HomeController>().setSelected(0);
                Get.offAll(() => const LoginScreen());
              },
            ),
            SizedBox(height: 10),
            AppButton(
              text: "Cancel",
              color: secondaryColor,
              onPressed: () {
                Get.back();
              },
            ),
          ],
        ),
      ),
    );
  }
}
