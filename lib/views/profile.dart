import 'package:flutter/material.dart';
import 'package:flutter_app_2/configs/colors.dart';
import 'package:flutter_app_2/views/dashboard.dart';
import 'package:flutter_app_2/views/logout.dart';
import 'package:get/get.dart';

String admissionNumber = "22-1234";
String institution = "Daystar University";
String email = "student@example.com";

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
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
              SizedBox(height: 25),
              Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: primaryColor,
                  child: Icon(Icons.person, size: 60, color: Colors.white),
                ),
              ),
              SizedBox(height: 10),
              Center(
                child: Text(
                  studentName,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ),
              SizedBox(height: 25),
              Card(
                child: ListTile(
                  leading: Icon(Icons.badge, color: primaryColor),
                  title: Text("Admission Number"),
                  subtitle: Text(admissionNumber),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.school, color: primaryColor),
                  title: Text("Institution"),
                  subtitle: Text(institution),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.email, color: primaryColor),
                  title: Text("Email"),
                  subtitle: Text(email),
                ),
              ),
              SizedBox(height: 25),
              MaterialButton(
                onPressed: () {
                  Get.to(() => const LogoutScreen());
                },
                color: primaryColor,
                height: 50,
                minWidth: double.infinity,
                child: Text(
                  "Log Out",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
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
