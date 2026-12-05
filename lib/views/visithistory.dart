import 'package:flutter/material.dart';
import 'package:flutter_app_2/configs/colors.dart';
import 'package:flutter_app_2/controllers/visitscontroller.dart';
import 'package:get/get.dart';

VisitsController visitsController = Get.put(VisitsController());

String formatVisitDate(DateTime d) {
  const days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
  const months = [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec",
  ];
  return "${days[d.weekday - 1]}, ${d.day} ${months[d.month - 1]}";
}

String formatVisitTime(DateTime d) {
  int hour = d.hour % 12 == 0 ? 12 : d.hour % 12;
  String minute = d.minute.toString().padLeft(2, '0');
  String period = d.hour >= 12 ? "PM" : "AM";
  return "$hour:$minute $period";
}

Widget visitCard(dynamic visit) {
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
  String device = visit['device_name'] ?? "No device";

  return Card(
    child: ListTile(
      leading: Icon(Icons.history, color: primaryColor),
      title: Text(formatVisitDate(checkIn)),
      subtitle: Text("$time\nDevice: $device"),
      isThreeLine: true,
    ),
  );
}

class VisitHistoryScreen extends StatelessWidget {
  const VisitHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    visitsController.getVisits();
    return Scaffold(
      appBar: AppBar(
        title: Text("Visit History"),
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
                "Your Visits",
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
                    if (visitsController.isLoading.value)
                      Center(child: CircularProgressIndicator()),
                    if (!visitsController.isLoading.value &&
                        visitsController.visits.isEmpty)
                      Text("No visits yet"),
                    for (var visit in visitsController.visits) visitCard(visit),
                  ],
                ),
              ),
              SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
