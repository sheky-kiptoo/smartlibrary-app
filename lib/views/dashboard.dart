import 'package:flutter/material.dart';
import 'package:flutter_app_2/configs/colors.dart';
import 'package:get/get.dart';
import 'package:flutter_app_2/controllers/auth_controller.dart';

String get studentName =>
    (authController.user['first_name'] ?? "Student").toString();
RxBool isCheckedIn = false.obs;
RxString checkInTime = "".obs;
RxString selectedDevice = "".obs;
String visitsThisMonth = "12";
String hoursThisMonth = "34 hrs";

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 15),
              Text(
                "Welcome, $studentName",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
              SizedBox(height: 15),
              Obx(
                () => Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Library Status",
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                          SizedBox(height: 5),
                          Text(
                            isCheckedIn.value
                                ? "Currently checked in"
                                : "Not checked in",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            isCheckedIn.value
                                ? "Since ${checkInTime.value}"
                                : "Scan the QR code to check in",
                            style: TextStyle(color: Colors.white),
                          ),
                          if (isCheckedIn.value)
                            Text(
                              selectedDevice.value == ""
                                  ? "No device today"
                                  : "Device: ${selectedDevice.value}",
                              style: TextStyle(color: Colors.white),
                            ),
                        ],
                      ),
                    ),
                    if (isCheckedIn.value)
                      Padding(
                        padding: EdgeInsets.only(top: 15),
                        child: MaterialButton(
                          onPressed: () {
                            isCheckedIn.value = false;
                            checkInTime.value = "";
                            selectedDevice.value = "";
                            Get.snackbar(
                              "Check Out",
                              "You have checked out. See you again soon!",
                              snackPosition: SnackPosition.BOTTOM,
                            );
                          },
                          color: secondaryColor,
                          height: 50,
                          minWidth: double.infinity,
                          child: Text(
                            "Check Out",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        border: Border.all(color: primaryColor),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [
                          Text(
                            visitsThisMonth,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: primaryColor,
                            ),
                          ),
                          Text("Visits this month"),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        border: Border.all(color: primaryColor),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [
                          Text(
                            hoursThisMonth,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: primaryColor,
                            ),
                          ),
                          Text("Hours this month"),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Text(
                "Recent Visits",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
              SizedBox(height: 5),
              Card(
                child: ListTile(
                  leading: Icon(Icons.local_library, color: primaryColor),
                  title: Text("Main Library"),
                  subtitle: Text("Thu, 5 Nov • 9:15 AM - 12:40 PM"),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.local_library, color: primaryColor),
                  title: Text("Main Library"),
                  subtitle: Text("Wed, 4 Nov • 2:00 PM - 5:10 PM"),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.local_library, color: primaryColor),
                  title: Text("Main Library"),
                  subtitle: Text("Mon, 2 Nov • 10:30 AM - 1:05 PM"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
