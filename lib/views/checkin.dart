import 'package:flutter/material.dart';
import 'package:flutter_app_2/configs/colors.dart';
import 'package:flutter_app_2/controllers/homecontroller.dart';
import 'package:flutter_app_2/views/dashboard.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

String libraryCode = "LIBRAPASS-MAIN-LIBRARY";
RxString scanMessage = "Point the camera at the library QR code".obs;
RxInt checkInStep = 0.obs;
RxList<String> myDevices = ["HP Pavilion - SN: 5CD1234XYZ"].obs;

TextEditingController deviceNameController = TextEditingController();
TextEditingController serialNumberController = TextEditingController();

void finishCheckIn(BuildContext context, String device) {
  isCheckedIn.value = true;
  checkInTime.value = TimeOfDay.now().format(context);
  selectedDevice.value = device;
  checkInStep.value = 0;
  scanMessage.value = "Point the camera at the library QR code";
  Get.find<HomeController>().setSelected(0);
  Get.snackbar(
    "Check In",
    "You have checked in successfully",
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
            if (checkInStep.value == 0) {
              return Column(
                children: [
                  SizedBox(height: 25),
                  Text(
                    "Scan to Check In",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                  SizedBox(height: 15),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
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
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  MaterialButton(
                    onPressed: () {
                      checkInStep.value = 1;
                    },
                    color: primaryColor,
                    height: 50,
                    minWidth: double.infinity,
                    child: Text(
                      "Simulate Scan",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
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
                  MaterialButton(
                    onPressed: () {
                      checkInStep.value = 2;
                    },
                    color: primaryColor,
                    height: 50,
                    minWidth: double.infinity,
                    child: Text(
                      "Yes, I have a device",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  MaterialButton(
                    onPressed: () {
                      finishCheckIn(context, "");
                    },
                    color: secondaryColor,
                    height: 50,
                    minWidth: double.infinity,
                    child: Text(
                      "No device today",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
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
                  for (var device in myDevices)
                    Card(
                      child: ListTile(
                        leading: Icon(Icons.laptop_mac, color: primaryColor),
                        title: Text(device),
                        onTap: () {
                          finishCheckIn(context, device);
                        },
                      ),
                    ),
                  SizedBox(height: 25),
                  MaterialButton(
                    onPressed: () {
                      checkInStep.value = 3;
                    },
                    color: primaryColor,
                    height: 50,
                    minWidth: double.infinity,
                    child: Text(
                      "My device is not listed",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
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
                  MaterialButton(
                    onPressed: () {
                      if (deviceNameController.text.isEmpty ||
                          serialNumberController.text.isEmpty) {
                        Get.snackbar(
                          "Add Device",
                          "Please fill in the device name and serial number",
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      } else {
                        String newDevice =
                            "${deviceNameController.text} - SN: ${serialNumberController.text}";
                        myDevices.add(newDevice);
                        deviceNameController.clear();
                        serialNumberController.clear();
                        finishCheckIn(context, newDevice);
                      }
                    },
                    color: primaryColor,
                    height: 50,
                    minWidth: double.infinity,
                    child: Text(
                      "Save Device",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  MaterialButton(
                    onPressed: () {
                      checkInStep.value = 2;
                    },
                    color: secondaryColor,
                    height: 50,
                    minWidth: double.infinity,
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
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
