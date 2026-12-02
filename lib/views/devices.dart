import 'package:flutter/material.dart';
import 'package:flutter_app_2/configs/colors.dart';
import 'package:flutter_app_2/controllers/devicescontroller.dart';
import 'package:get/get.dart';

TextEditingController newDeviceNameController = TextEditingController();
TextEditingController newDeviceSerialController = TextEditingController();
DevicesController devicesController = Get.put(DevicesController());

class DevicesScreen extends StatelessWidget {
  const DevicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    devicesController.getDevices();
    return Scaffold(
      appBar: AppBar(
        title: Text("My Devices"),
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
                "Registered Devices",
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
                    if (devicesController.isLoading.value)
                      Center(child: CircularProgressIndicator()),
                    if (!devicesController.isLoading.value &&
                        devicesController.devices.isEmpty)
                      Text("No devices registered yet"),
                    for (var device in devicesController.devices)
                      Card(
                        child: ListTile(
                          leading:
                              (device['images'] == null ||
                                  device['images'].toString().isEmpty)
                              ? Icon(
                                  Icons.laptop_mac,
                                  size: 40,
                                  color: primaryColor,
                                )
                              : Image.network(
                                  "http://localhost/smart_library/${device['images']}",
                                  width: 56,
                                  height: 56,
                                  fit: BoxFit.cover,
                                  webHtmlElementStrategy:
                                      WebHtmlElementStrategy.prefer,
                                  errorBuilder: (context, error, stack) => Icon(
                                    Icons.laptop_mac,
                                    size: 40,
                                    color: primaryColor,
                                  ),
                                ),
                          title: Text(device['device_name']),
                          subtitle: Text("Serial: ${device['serial_number']}"),
                          trailing: IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () async {
                              String message = await devicesController
                                  .deleteDevice(device['id']);
                              Get.snackbar(
                                "Remove Device",
                                message,
                                snackPosition: SnackPosition.BOTTOM,
                              );
                            },
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(height: 25),
              Text(
                "Add a Device",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Device Name",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: newDeviceNameController,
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
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: newDeviceSerialController,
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
                onPressed: () async {
                  if (newDeviceNameController.text.isEmpty ||
                      newDeviceSerialController.text.isEmpty) {
                    Get.snackbar(
                      "Add Device",
                      "Please fill in the device name and serial number",
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  } else {
                    String message = await devicesController.addDevice(
                      newDeviceNameController.text,
                      newDeviceSerialController.text,
                    );
                    newDeviceNameController.clear();
                    newDeviceSerialController.clear();
                    Get.snackbar(
                      "Add Device",
                      message,
                      snackPosition: SnackPosition.BOTTOM,
                    );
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
              SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
