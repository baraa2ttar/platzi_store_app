import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Login_controller/Auth_controller.dart';


class LoginPage extends StatelessWidget {
  final AuthController controller = Get.put(AuthController());
  final bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6DD5FA), Color(0xFF2980B9)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 8,
              margin: EdgeInsets.symmetric(horizontal: 24),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.lock_outline,
                      size: 64,
                      color: Color(0xFF2980B9),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Welcome Back!',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2980B9),
                      ),
                    ),
                    SizedBox(height: 24),
                    Column(
                      children: [
                        TextField(
                          decoration: InputDecoration(
                            labelText: 'Email',
                            prefixIcon: Icon(Icons.email_outlined),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onChanged: (value) => controller.email.value = value,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        SizedBox(height: 16),
                        ObscureTextField(
                          controller: controller,
                          obscureText: _obscurePassword,
                          onChanged: (value) => controller.password.value = value,
                        ),
                        SizedBox(height: 24),
                        Obx(
                              () => controller.isLoading.value
                              ? CircularProgressIndicator()
                              : SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFF2980B9),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding: EdgeInsets.symmetric(vertical: 14),
                              ),
                              onPressed: () async {
                                if (controller.email.value.isNotEmpty &&
                                    controller.password.value.isNotEmpty) {
                                  await controller.login();
                                  if (controller.isLoginSuccessful.value) {
                                    Get.offAllNamed('/HomePage'); // Adjust route as needed
                                  } else {
                                    Get.snackbar("Error", "Login failed");
                                  }
                                } else {
                                  Get.snackbar("Error", "Please fill in all fields");
                                }
                              },
                              child: Text(
                                'Login',
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 16),
                        TextButton(
                          onPressed: () => Get.toNamed('/SignUpScreen'),
                          child: Text(
                            "Don't have an account? Sign up",
                            style: TextStyle(color: Color(0xFF2980B9)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Custom TextField for password with visibility toggle
class ObscureTextField extends StatelessWidget {
  final AuthController controller;
  final bool obscureText;
  final ValueChanged<String> onChanged;

  ObscureTextField({
    required this.controller,
    required this.obscureText,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        labelText: 'Password',
        prefixIcon: Icon(Icons.lock_outline),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        suffixIcon: IconButton(
          icon: Icon(obscureText ? Icons.visibility : Icons.visibility_off),
          onPressed: () {
            // Toggle password visibility logic here
            controller.obscurePassword.value = !obscureText;
          },
        ),
      ),
      obscureText: obscureText,
      onChanged: onChanged,
    );
  }
}