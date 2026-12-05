import 'package:flutter/material.dart';
import 'package:flutter_app_2/configs/app_button.dart';
import 'package:flutter_app_2/configs/colors.dart';
import 'package:flutter_app_2/controllers/homecontroller.dart';
import 'package:flutter_app_2/views/dashboard.dart';
import 'package:flutter_app_2/views/devices.dart';
import 'package:flutter_app_2/views/visithistory.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

String libraryCode = "LIBRAPASS-MAIN-LIBRARY";
RxString scanMessage = "Point the camera at the library QR code".obs;
RxInt checkInStep = 0.obs;

TextEditingController deviceNameController = TextEditingController();
TextEditingController serialNumberController = TextEditingController();

Future<void> finishCheckIn(
  dynamic deviceId,
  String deviceName, {
  bool newDevice = false,
}) async {
  Map result = await visitsController.checkIn(deviceId);
  if (result['code'] == 1) {
    isCheckedIn.value = true;
    currentVisitId.value = int.parse(result['visit_id'].toString());
    checkInTime.value = formatVisitTime(DateTime.now());
    selectedDevice.value = deviceName;
  }
  checkInStep.value = 0;
  scanMessage.value = "Point the camera at the library QR code";
  Get.find<HomeController>().setSelected(0);
  Get.snackbar(
    "Check In",
    (result['code'] == 1 && newDevice)
        ? "Device saved and you have checked in successfully"
        : result['message'],
    snackPosition: SnackPosition.BOTTOM,
  );
}

class CheckInScreen extends StatelessWidget {
  const CheckInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Check In"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Obx(() {
            if (isCheckedIn.value) {
              return Column(
                children: [
                  SizedBox(height: 40),
                  Icon(Icons.check_circle, size: 80, color: primaryColor),
                  SizedBox(height: 10),
                  Text("You are already checked in", style: headingStyle()),
                  SizedBox(height: 8),
                  Text(
                    "Since ${checkInTime.value}. Check out from the dashboard before you scan again.",
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 25),
                  AppButton(
                    text: "Back to Dashboard",
                    onPressed: () {
                      Get.find<HomeController>().setSelected(0);
                    },
                  ),
                ],
              );
            } else if (checkInStep.value == 0) {
              return Column(
                children: [
                  SizedBox(height: 25),
                  Text("Scan to Check In", style: headingStyle()),
                  SizedBox(height: 15),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: SizedBox(
                      height: 300,
                      width: double.infinity,
                      child: MobileScanner(
                        onDetect: (result) {
                          String? code = result.barcodes.first.rawValue;
                          if (code == libraryCode) {
                            checkInStep.value = 1;
                          } else {
                            scanMessage.value =
                                "Invalid QR code, please try again";
                          }
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  Obx(
                    () => Text(
                      scanMessage.value,
                      textAlign: TextAlign.center,
                      style: headingStyle(),
                    ),
                  ),
                  SizedBox(height: 25),
                  AppButton(
                    text: "Simulate Scan",
                    onPressed: () {
                      checkInStep.value = 1;
                    },
                  ),
                ],
              );
            } else if (checkInStep.value == 1) {
              return Column(
                children: [
                  SizedBox(height: 25),
                  Icon(Icons.check_circle, size: 80, color: primaryColor),
                  SizedBox(height: 10),
                  Text(
                    "QR code accepted",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                  SizedBox(height: 25),
                  Text(
                    "Do you have a device with you today?",
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: 25),
                  AppButton(
                    text: "Yes, I have a device",
                    onPressed: () {
                      devicesController.getDevices();
                      checkInStep.value = 2;
                    },
                  ),
                  SizedBox(height: 10),
                  AppButton(
                    text: "No device today",
                    color: secondaryColor,
                    onPressed: () {
                      finishCheckIn(null, "");
                    },
                  ),
                ],
              );
            } else if (checkInStep.value == 2) {
              return Column(
                children: [
                  SizedBox(height: 25),
                  Text(
                    "Which device do you have?",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                  SizedBox(height: 15),
                  if (devicesController.devices.isEmpty)
                    Text("You have no registered devices yet"),
                  for (var device in devicesController.devices)
                    Card(
                      child: ListTile(
                        leading: Icon(Icons.laptop_mac, color: primaryColor),
                        title: Text(device['device_name'].toString()),
                        subtitle: Text("SN: ${device['serial_number']}"),
                        onTap: () {
                          finishCheckIn(
                            device['id'],
                            device['device_name'].toString(),
                          );
                        },
                      ),
                    ),
                  SizedBox(height: 25),
                  AppButton(
                    text: "My device is not listed",
                    onPressed: () {
                      checkInStep.value = 3;
                    },
                  ),
                ],
              );
            } else {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 25),
                  Text(
                    "Device Name",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                  TextField(
                    controller: deviceNameController,
                    decoration: InputDecoration(
                      hint: Text("e.g. HP Pavilion"),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      prefixIcon: Icon(Icons.laptop_mac),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Serial Number",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                  TextField(
                    controller: serialNumberController,
                    decoration: InputDecoration(
                      hint: Text("Enter the serial number"),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      prefixIcon: Icon(Icons.tag),
                    ),
                  ),
                  SizedBox(height: 25),
                  AppButton(
                    text: "Save Device",
                    onPressed: () async {
                      if (deviceNameController.text.isEmpty ||
                          serialNumberController.text.isEmpty) {
                        Get.snackbar(
                          "Add Device",
                          "Please fill in the device name and serial number",
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      } else {
                        String name = deviceNameController.text.trim();
                        String serial = serialNumberController.text.trim();
                        String message = await devicesController.addDevice(
                          name,
                          serial,
                        );
                        var saved = devicesController.devices.firstWhere(
                          (device) => device['serial_number'] == serial,
                          orElse: () => null,
                        );
                        if (saved != null) {
                          deviceNameController.clear();
                          serialNumberController.clear();
                          finishCheckIn(
                            saved['id'],
                            saved['device_name'].toString(),
                            newDevice: true,
                          );
                        } else {
                          Get.snackbar(
                            "Add Device",
                            message,
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        }
                      }
                    },
                  ),
                  SizedBox(height: 10),
                  AppButton(
                    text: "Cancel",
                    color: secondaryColor,
                    onPressed: () {
                      checkInStep.value = 2;
                    },
                  ),
                ],
              );
            }
          }),
        ),
      ),
    );
  }
}
