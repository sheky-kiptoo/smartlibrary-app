import 'package:flutter_app_2/views/home.dart';
import 'package:flutter_app_2/views/login.dart';
import 'package:flutter_app_2/views/registration.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

var myRoutes =[
  GetPage(name: "/", page:() => LoginScreen()),
  GetPage(name: "/register", page:() => RegisterScreen()),
  GetPage(name: "/home", page: () => HomeScreen()),
];
