import 'package:flutter/material.dart';
import 'package:flutter_app_2/configs/colors.dart';
import 'package:flutter_app_2/controllers/auth_controller.dart';
import 'package:flutter_app_2/views/auth_layout.dart';
import 'package:get/get.dart';

TextEditingController firstNameController = TextEditingController();
TextEditingController lastNameController = TextEditingController();
TextEditingController emailController = TextEditingController();
TextEditingController registerAdmissionController = TextEditingController();
TextEditingController registerPhoneController = TextEditingController();
TextEditingController registerPasswordController = TextEditingController();
RxBool hideRegisterPassword = true.obs;

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      panelTitle: "Join LibraPass",
      panelSubtitle: "Register once, then check in with a quick scan.",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Create your account",
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "It only takes a minute.",
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
          const SizedBox(height: 32),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    authLabel("First name"),
                    TextField(
                      controller: firstNameController,
                      decoration: InputDecoration(
                        hintText: "First name",
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 22,
                          horizontal: 16,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: primaryColor, width: 2),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    authLabel("Last name"),
                    TextField(
                      controller: lastNameController,
                      decoration: InputDecoration(
                        hintText: "Last name",
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 22,
                          horizontal: 16,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: primaryColor, width: 2),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          authLabel("Admission number"),
          TextField(
            controller: registerAdmissionController,
            decoration: authDecoration("e.g. 22-1234", Icons.badge_outlined),
          ),
          const SizedBox(height: 20),
          authLabel("Email"),
          TextField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: authDecoration(
              "Your email address",
              Icons.email_outlined,
            ),
          ),
          const SizedBox(height: 20),
          authLabel("Phone number"),
          TextField(
            controller: registerPhoneController,
            keyboardType: TextInputType.phone,
            decoration: authDecoration("e.g. 0712345678", Icons.phone_outlined),
          ),
          const SizedBox(height: 20),
          authLabel("Password"),
          Obx(
            () => TextField(
              controller: registerPasswordController,
              obscureText: hideRegisterPassword.value,
              decoration: authDecoration(
                "Create a password",
                Icons.lock_outline,
                suffix: IconButton(
                  icon: Icon(
                    hideRegisterPassword.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: () =>
                      hideRegisterPassword.value = !hideRegisterPassword.value,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            style: authButtonStyle(),
            onPressed: () async {
              if (firstNameController.text.isEmpty ||
                  lastNameController.text.isEmpty ||
                  registerAdmissionController.text.isEmpty ||
                  emailController.text.isEmpty ||
                  registerPhoneController.text.isEmpty ||
                  registerPasswordController.text.isEmpty) {
                Get.snackbar(
                  "Registration",
                  "Please fill in all the fields",
                  snackPosition: SnackPosition.BOTTOM,
                );
              } else if (registerPhoneController.text.length < 10) {
                Get.snackbar(
                  "Registration",
                  "Please enter a valid phone number with at least 10 digits",
                  snackPosition: SnackPosition.BOTTOM,
                );
              } else {
                bool ok = await authController.register(
                  firstName: firstNameController.text.trim(),
                  lastName: lastNameController.text.trim(),
                  email: emailController.text.trim(),
                  phone: registerPhoneController.text.trim(),
                  admissionNumber: registerAdmissionController.text.trim(),
                  password: registerPasswordController.text.trim(),
                );
                if (ok) {
                  String welcomeName = firstNameController.text;
                  bool loggedIn = await authController.login(
                    registerAdmissionController.text.trim(),
                    registerPasswordController.text.trim(),
                  );
                  firstNameController.clear();
                  lastNameController.clear();
                  emailController.clear();
                  registerAdmissionController.clear();
                  registerPhoneController.clear();
                  registerPasswordController.clear();
                  Get.snackbar(
                    "Registration",
                    "Welcome $welcomeName, your account has been created",
                    snackPosition: SnackPosition.BOTTOM,
                  );
                  if (loggedIn) {
                    Get.offAllNamed("/home");
                  } else {
                    Get.back();
                  }
                }
              }
            },
            child: const Text("Register"),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              const Text(
                "Already have an account?",
                style: TextStyle(color: Colors.black54),
              ),
              const SizedBox(width: 5),
              GestureDetector(
                onTap: () => Get.back(),
                child: Text(
                  "Log in",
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
