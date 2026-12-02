import 'package:flutter/material.dart';
import 'package:flutter_app_2/configs/colors.dart';
import 'package:flutter_app_2/controllers/homecontroller.dart';
import 'package:flutter_app_2/views/checkin.dart';
import 'package:flutter_app_2/views/dashboard.dart';
import 'package:flutter_app_2/views/devices.dart';
import 'package:flutter_app_2/views/profile.dart';
import 'package:flutter_app_2/views/visithistory.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
//import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:molten_navigationbar_flutter/molten_navigationbar_flutter.dart';

HomeController homeController = Get.put(HomeController(), permanent: true);

List<Widget> pages = [
  DashboardScreen(),
  CheckInScreen(),
  DevicesScreen(),
  VisitHistoryScreen(),
  ProfileScreen(),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: pages[homeController.selectedIndex.value],
        bottomNavigationBar: MoltenBottomNavigationBar(
          selectedIndex: homeController.selectedIndex.value,
          onTabChange: (clickedIndex) {
            homeController.setSelected(clickedIndex);
          },
          barColor: primaryColor,
          domeCircleColor: Colors.white,

          tabs: [
            MoltenTab(
              icon: Icon(
                Icons.dashboard,
                color: homeController.selectedIndex.value == 0
                    ? primaryColor
                    : Colors.white,
              ),
            ),
            MoltenTab(
              icon: Icon(
                Icons.qr_code_scanner,
                color: homeController.selectedIndex.value == 1
                    ? primaryColor
                    : Colors.white,
              ),
            ),
            MoltenTab(
              icon: Icon(
                Icons.laptop_mac,
                color: homeController.selectedIndex.value == 2
                    ? primaryColor
                    : Colors.white,
              ),
            ),
            MoltenTab(
              icon: Icon(
                Icons.history,
                color: homeController.selectedIndex.value == 3
                    ? primaryColor
                    : Colors.white,
              ),
            ),
            MoltenTab(
              icon: Icon(
                Icons.person,
                color: homeController.selectedIndex.value == 4
                    ? primaryColor
                    : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
