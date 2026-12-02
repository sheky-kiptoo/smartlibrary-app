import 'package:flutter/material.dart';
import 'package:flutter_app_2/configs/colors.dart';
import 'package:flutter_app_2/controllers/auth_controller.dart';
import 'package:flutter_app_2/controllers/logincontroller.dart';
import 'package:flutter_app_2/views/auth_layout.dart';
import 'package:get/get.dart';

TextEditingController usernameController = TextEditingController();
TextEditingController passwordController = TextEditingController();
Logincontroller loginController = Get.put(Logincontroller());
RxBool hideLoginPassword = true.obs;

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    usernameController.text = loginController.readUsername();

    return AuthLayout(
      panelTitle: "LibraPass",
      panelSubtitle: "Skip the visitor book. Scan, check in and go.",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Welcome back",
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "Log in to check in at the library.",
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
          const SizedBox(height: 40),
          authLabel("Admission number"),
          TextField(
            controller: usernameController,
            decoration: authDecoration("e.g. 22-1234", Icons.person_outline),
          ),
          const SizedBox(height: 24),
          authLabel("Password"),
          Obx(
            () => TextField(
              controller: passwordController,
              obscureText: hideLoginPassword.value,
              decoration: authDecoration(
                "Enter your password",
                Icons.lock_outline,
                suffix: IconButton(
                  icon: Icon(
                    hideLoginPassword.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: () =>
                      hideLoginPassword.value = !hideLoginPassword.value,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            style: authButtonStyle(),
            onPressed: () async {
              if (usernameController.text.isEmpty ||
                  passwordController.text.isEmpty) {
                Get.snackbar(
                  "Missing details",
                  "Please fill in the admission number and the password",
                  snackPosition: SnackPosition.BOTTOM,
                );
              } else {
                bool ok = await authController.login(
                  usernameController.text.trim(),
                  passwordController.text.trim(),
                );
                if (ok) {
                  loginController.saveUsername(usernameController.text);
                  Get.offAndToNamed("/home");
                }
              }
            },
            child: const Text("Log in"),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              const Text(
                "No account?",
                style: TextStyle(color: Colors.black54),
              ),
              const SizedBox(width: 5),
              GestureDetector(
                onTap: () => Get.toNamed("/register"),
                child: Text(
                  "Register",
                  style: TextStyle(
                    color: primaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
