import 'package:flutter/material.dart';
import 'package:flutter_app_2/configs/routes.dart';
//import 'package:flutter_app_2/views/login.dart';
//import 'package:flutter_app_2/views/registration.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(DaystarApp());
}

class DaystarApp extends StatelessWidget {
  const DaystarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      getPages: myRoutes,
    );
  }
}
