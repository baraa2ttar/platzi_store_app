import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SignUpController extends GetxController {
  var name = ''.obs;
  var email = ''.obs;
  var password = ''.obs;
  var confirmPassword = ''.obs;
  var isLoading = false.obs;
  var isSignUpSuccessful = false.obs;
  var obscurePassword = true.obs;
  var obscureConfirmPassword = true.obs;

  // Sign up method
  Future<void> signUp() async {
    // Validate inputs
    if (!_validateInputs()) {
      return;
    }

    isLoading.value = true;
    isSignUpSuccessful.value = false;

    try {
      final response = await http.post(
        Uri.parse('https://api.escuelajs.co/api/v1/users/'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'name': name.value,
          'email': email.value,
          'password': password.value,
          'avatar': 'https://picsum.photos/800', // Default avatar
        }),
      );

      print('Sign Up Status Code: ${response.statusCode}');
      print('Sign Up Response Body: ${response.body}');

      if (response.statusCode == 201) {
        // Parse the response body
        final Map<String, dynamic> data = json.decode(response.body);

        isSignUpSuccessful.value = true;

        Get.snackbar(
          "Success",
          "Account created successfully! Please login with your credentials.",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: Duration(seconds: 3),
        );

        // Navigate back to login page after successful signup
        Future.delayed(Duration(seconds: 2), () {
          Get.back(); // Go back to login page
        });
      } else {
        // Handle signup failure
        String errorMessage = 'Sign up failed';
        try {
          final Map<String, dynamic> errorData = json.decode(response.body);
          if (errorData.containsKey('message')) {
            errorMessage = errorData['message'];
          }
        } catch (e) {
          errorMessage = 'Sign up failed: ${response.body}';
        }

        Get.snackbar(
          "Error",
          errorMessage,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (error) {
      print('Sign Up Error: $error');
      Get.snackbar(
        "Error",
        "Sign up failed: $error",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Validate inputs
  bool _validateInputs() {
    if (name.value.trim().isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter your name",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }

    if (email.value.trim().isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter your email",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }

    // Basic email validation
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email.value)) {
      Get.snackbar(
        "Error",
        "Please enter a valid email address",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }

    if (password.value.isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter a password",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }

    if (password.value.length < 4) {
      Get.snackbar(
        "Error",
        "Password must be at least 4 characters long",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }

    if (confirmPassword.value.isEmpty) {
      Get.snackbar(
        "Error",
        "Please confirm your password",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }

    if (password.value != confirmPassword.value) {
      Get.snackbar(
        "Error",
        "Passwords do not match",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }

    return true;
  }

  // Toggle password visibility
  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  // Toggle confirm password visibility
  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }
}
