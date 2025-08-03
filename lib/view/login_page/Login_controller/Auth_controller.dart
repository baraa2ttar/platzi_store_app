import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:platzi_store_app/core/constant/app_routs.dart';

class AuthController extends GetxController {
  var email = ''.obs;
  var password = ''.obs;
  var isLoading = false.obs;
  var isLoginSuccessful = false.obs; // To track login status
  var accessToken = ''.obs; // To store access token
  var refreshToken = ''.obs; // To store refresh token
  var obscurePassword = true.obs; // To manage password visibility

  // Login method
  Future<void> login() async {
    isLoading.value = true;
    isLoginSuccessful.value = false; // Reset success status

    try {
      final response = await http.post(
        Uri.parse('https://api.escuelajs.co/api/v1/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'email': email.value, 'password': password.value}),
      );

      // Print the status code to the terminal
      print('Status Code: ${response.statusCode}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Parse the response body
        final Map<String, dynamic> data = json.decode(response.body);
        accessToken.value = data['access_token'];
        refreshToken.value = data['refresh_token'];
        isLoginSuccessful.value = true;

        // Store tokens in Shared Preferences
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('access_token', accessToken.value);
        await prefs.setString('refresh_token', refreshToken.value);

        print('AuthController: Access token stored: ${accessToken.value}');
        print('AuthController: Refresh token stored: ${refreshToken.value}');

        Get.snackbar("Success", "Logged in successfully!");

        // Navigate to home screen
        Get.offAllNamed(
          AppRouts.homeScreen,
        ); // Use offAllNamed to clear the navigation stack
      } else {
        // Handle login failure
        Get.snackbar("Error", "Login failed: ${response.body}");
      }
    } catch (error) {
      print('Error: $error'); // Print error details
      Get.snackbar("Error", "Login failed: $error");
    } finally {
      isLoading.value = false;
    }
  }

  // Method to load tokens from Shared Preferences
  Future<void> loadTokens() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    accessToken.value = prefs.getString('access_token') ?? '';
    refreshToken.value = prefs.getString('refresh_token') ?? '';

    print(
      'AuthController: Loaded access token: ${accessToken.value.isNotEmpty ? 'Yes' : 'No'}',
    );
    print(
      'AuthController: Loaded refresh token: ${refreshToken.value.isNotEmpty ? 'Yes' : 'No'}',
    );
  }

  // Logout method
  Future<void> logout() async {
    try {
      // Clear stored tokens
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.remove('access_token');
      await prefs.remove('refresh_token');

      // Reset controller state
      accessToken.value = '';
      refreshToken.value = '';
      email.value = '';
      password.value = '';
      isLoginSuccessful.value = false;

      print('Logout successful - tokens cleared');
    } catch (error) {
      print('Error during logout: $error');
    }
  }
}
