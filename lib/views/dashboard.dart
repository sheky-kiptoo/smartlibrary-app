import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app_2/configs/app_button.dart';
import 'package:flutter_app_2/configs/colors.dart';
import 'package:flutter_app_2/controllers/auth_controller.dart';
import 'package:flutter_app_2/controllers/homecontroller.dart';
import 'package:flutter_app_2/views/visithistory.dart';
import 'package:get/get.dart';

String get studentName =>
    (authController.user['first_name'] ?? "Student").toString();
RxBool isCheckedIn = false.obs;
RxString checkInTime = "".obs;
RxString selectedDevice = "".obs;
RxInt currentVisitId = 0.obs;

void syncCheckInStatus() {
  var open = visitsController.visits.firstWhere(
    (visit) => visit['check_out_time'] == null,
    orElse: () => null,
  );
  if (open == null) {
    isCheckedIn.value = false;
    currentVisitId.value = 0;
    checkInTime.value = "";
    selectedDevice.value = "";
  } else {
    isCheckedIn.value = true;
    currentVisitId.value = int.parse(open['id'].toString());
    checkInTime.value = formatVisitTime(
      DateTime.parse(open['check_in_time'].toString().replaceFirst(' ', 'T')),
    );
    selectedDevice.value = open['device_name'] ?? "";
  }
}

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
  if (minutes < 60) return "$minutes min";
  return "${(minutes / 60).toStringAsFixed(1)} hrs";
}

Widget statTile(IconData icon, String value, String label) {
  return HoverCard(
    padding: EdgeInsets.all(16),
    child: Column(
      children: [
        Icon(icon, color: accentColor),
        SizedBox(height: 8),
        Text(value, style: headingStyle(size: 26)),
        Text(label),
      ],
    ),
  );
}

Widget hoursChart() {
  var completed = visitsController.visits
      .where((visit) => visit['check_out_time'] != null)
      .take(6)
      .toList()
      .reversed
      .toList();

  if (completed.isEmpty) {
    return HoverCard(
      padding: EdgeInsets.all(16),
      child: Text("No completed visits yet"),
    );
  }

  List<DateTime> starts = [];
  List<double> minutes = [];
  for (var visit in completed) {
    DateTime start = DateTime.parse(
      visit['check_in_time'].toString().replaceFirst(' ', 'T'),
    );
    DateTime end = DateTime.parse(
      visit['check_out_time'].toString().replaceFirst(' ', 'T'),
    );
    starts.add(start);
    minutes.add(end.difference(start).inMinutes.toDouble());
  }

  double maxMinutes = minutes.reduce((a, b) => a > b ? a : b);
  bool useHours = maxMinutes >= 120;
  double divisor = useHours ? 60 : 1;

  List<FlSpot> spots = [];
  for (int i = 0; i < minutes.length; i++) {
    spots.add(FlSpot(i.toDouble(), minutes[i] / divisor));
  }

  double maxValue = maxMinutes / divisor;
  double topY = maxValue < 4 ? 4 : maxValue * 1.25;
  double step = (topY / 4).ceilToDouble();
  topY = step * 4;

  return HoverCard(
    padding: EdgeInsets.fromLTRB(8, 16, 20, 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 8, bottom: 12),
          child: Text(
            useHours ? "Hours spent" : "Minutes spent",
            style: TextStyle(fontSize: 12),
          ),
        ),
        SizedBox(
          height: 200,
          child: LineChart(
            LineChartData(
              minX: -0.4,
              maxX: spots.length - 0.6,
              minY: 0,
              maxY: topY,
              borderData: FlBorderData(show: false),
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval: step,
                getDrawingHorizontalLine: (value) =>
                    FlLine(color: lineColor, strokeWidth: 1),
              ),
              titlesData: FlTitlesData(
                topTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 34,
                    interval: step,
                    getTitlesWidget: (value, meta) => Text(
                      value.toInt().toString(),
                      style: TextStyle(fontSize: 11),
                    ),
                  ),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 42,
                    interval: 1,
                    getTitlesWidget: (value, meta) {
                      if (value != value.roundToDouble() ||
                          value < 0 ||
                          value >= starts.length) {
                        return SizedBox();
                      }
                      DateTime d = starts[value.toInt()];
                      return Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text(
                          "${d.day}/${d.month}\n${formatVisitTime(d)}",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 11),
                        ),
                      );
                    },
                  ),
                ),
              ),
              lineBarsData: [
                LineChartBarData(
                  spots: spots,
                  isCurved: spots.length > 2,
                  curveSmoothness: 0.25,
                  color: primaryColor,
                  barWidth: 3,
                  dotData: FlDotData(
                    show: true,
                    getDotPainter: (spot, percent, bar, index) =>
                        FlDotCirclePainter(
                          radius: 5,
                          color: Colors.white,
                          strokeWidth: 3,
                          strokeColor: primaryColor,
                        ),
                  ),
                  belowBarData: BarAreaData(
                    show: true,
                    color: primaryColor.withAlpha(35),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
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
  return HoverCard(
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
    visitsController.getVisits().then((_) => syncCheckInStatus());
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8),
              Text("Welcome, $studentName", style: headingStyle(size: 28)),
              SizedBox(height: 16),
              Obx(
                () => Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: isCheckedIn.value
                                      ? accentColor
                                      : Colors.white54,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              SizedBox(width: 8),
                              Text(
                                "Library Status",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Text(
                            isCheckedIn.value
                                ? "Currently checked in"
                                : "Not checked in",
                            style: headingStyle(size: 26)
                                .copyWith(color: Colors.white),
                          ),
                          SizedBox(height: 4),
                          Text(
                            isCheckedIn.value
                                ? "Since ${checkInTime.value}"
                                : "Scan the QR code to check in",
                            style: TextStyle(color: Colors.white70),
                          ),
                          if (isCheckedIn.value)
                            Text(
                              selectedDevice.value == ""
                                  ? "No device today"
                                  : "Device: ${selectedDevice.value}",
                              style: TextStyle(color: Colors.white70),
                            ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    if (isCheckedIn.value)
                      AppButton(
                        text: "Check Out",
                        color: secondaryColor,
                        onPressed: () async {
                          Map result = await visitsController.checkOut(
                            currentVisitId.value,
                          );
                          if (result['code'] == 1) {
                            isCheckedIn.value = false;
                            currentVisitId.value = 0;
                            checkInTime.value = "";
                            selectedDevice.value = "";
                            visitsController.getVisits();
                          }
                          Get.snackbar(
                            "Check Out",
                            result['message'],
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        },
                      )
                    else
                      AppButton(
                        text: "Check In",
                        onPressed: () {
                          Get.find<HomeController>().setSelected(1);
                        },
                      ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Obx(
                () => Row(
                  children: [
                    Expanded(
                      child: statTile(
                        Icons.history,
                        visitsController.visits.length.toString(),
                        "Total visits",
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: statTile(
                        Icons.schedule,
                        totalHours(),
                        "Total hours",
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Text("Hours per visit", style: headingStyle()),
              SizedBox(height: 8),
              Obx(() => hoursChart()),
              SizedBox(height: 16),
              Text("Recent Visits", style: headingStyle()),
              SizedBox(height: 8),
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
