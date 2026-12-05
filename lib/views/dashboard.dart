import 'package:flutter/material.dart';
import 'package:flutter_app_2/configs/app_button.dart';
import 'package:flutter_app_2/configs/colors.dart';
import 'package:flutter_app_2/controllers/auth_controller.dart';
import 'package:flutter_app_2/views/visithistory.dart';
import 'package:get/get.dart';

String get studentName =>
    (authController.user['first_name'] ?? "Student").toString();
RxBool isCheckedIn = false.obs;
RxString checkInTime = "".obs;
RxString selectedDevice = "".obs;

String totalHours() {
  int minutes = 0;
  for (var visit in visitsController.visits) {
    if (visit['check_out_time'] != null) {
      DateTime start = DateTime.parse(
        visit['check_in_time'].toString().replaceFirst(' ', 'T'),
      );
      DateTime end = DateTime.parse(
        visit['check_out_time'].toString().replaceFirst(' ', 'T'),
      );
      minutes += end.difference(start).inMinutes;
    }
  }
  return "${(minutes / 60).toStringAsFixed(1)} hrs";
}

Widget recentVisitCard(dynamic visit) {
  DateTime checkIn = DateTime.parse(
    visit['check_in_time'].toString().replaceFirst(' ', 'T'),
  );
  String time = formatVisitTime(checkIn);
  if (visit['check_out_time'] == null) {
    time = "$time - still checked in";
  } else {
    DateTime checkOut = DateTime.parse(
      visit['check_out_time'].toString().replaceFirst(' ', 'T'),
    );
    time = "$time - ${formatVisitTime(checkOut)}";
  }
  return Card(
    child: ListTile(
      leading: Icon(Icons.local_library, color: primaryColor),
      title: Text("Main Library"),
      subtitle: Text("${formatVisitDate(checkIn)} • $time"),
    ),
  );
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    visitsController.getVisits();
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
                        child: AppButton(
                          text: "Check Out",
                          color: secondaryColor,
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
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(height: 15),
              Obx(
                () => Row(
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
                              visitsController.visits.length.toString(),
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: primaryColor,
                              ),
                            ),
                            Text("Total visits"),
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
                              totalHours(),
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: primaryColor,
                              ),
                            ),
                            Text("Total hours"),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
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
              Obx(
                () => Column(
                  children: [
                    if (!visitsController.isLoading.value &&
                        visitsController.visits.isEmpty)
                      Text("No visits yet"),
                    for (var visit in visitsController.visits.take(3))
                      recentVisitCard(visit),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
