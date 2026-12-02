import 'package:flutter/material.dart';
import 'package:flutter_app_2/configs/colors.dart';

List<Map<String, String>> visits = [
  {"date": "Thu, 5 Nov", "time": "9:15 AM - 12:40 PM", "device": "HP Pavilion"},
  {"date": "Wed, 4 Nov", "time": "2:00 PM - 5:10 PM", "device": "No device"},
  {"date": "Mon, 2 Nov", "time": "10:30 AM - 1:05 PM", "device": "HP Pavilion"},
  {
    "date": "Fri, 30 Oct",
    "time": "8:45 AM - 11:30 AM",
    "device": "Lenovo ThinkPad",
  },
  {"date": "Thu, 29 Oct", "time": "1:15 PM - 4:00 PM", "device": "No device"},
];

class VisitHistoryScreen extends StatelessWidget {
  const VisitHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
              for (var visit in visits)
                Card(
                  child: ListTile(
                    leading: Icon(Icons.history, color: primaryColor),
                    title: Text("${visit["date"]}"),
                    subtitle: Text(
                      "${visit["time"]}\nDevice: ${visit["device"]}",
                    ),
                    isThreeLine: true,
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
