import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constant/app_routs.dart';

class ProfileController extends GetxController {
  var user = Rxn<User>();
  var isLoading = false.obs;
  var error = ''.obs;
  var accessToken = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadAccessToken();
  }

  Future<void> loadAccessToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    accessToken.value = prefs.getString('access_token') ?? '';

    print(
      'ProfileController: Access token loaded: ${accessToken.value.isNotEmpty ? 'Yes' : 'No'}',
    );
    print('ProfileController: Access token: ${accessToken.value}');

    if (accessToken.value.isNotEmpty) {
      fetchUserProfile();
    } else {
      print('ProfileController: No access token found, cannot fetch profile');
    }
  }

  Future<void> fetchUserProfile() async {
    if (accessToken.value.isEmpty) {
      error.value = 'No access token available';
      print('ProfileController: No access token available for profile fetch');
      return;
    }

    isLoading.value = true;
    error.value = '';
    print('ProfileController: Fetching user profile...');

    try {
      final response = await http.get(
        Uri.parse('https://api.escuelajs.co/api/v1/auth/profile'),
        headers: {
          'Authorization': 'Bearer ${accessToken.value}',
          'Content-Type': 'application/json',
        },
      );

      print('ProfileController: Response status: ${response.statusCode}');
      print('ProfileController: Response body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> data = json.decode(response.body);
        user.value = User.fromJson(data);
        error.value = '';
        print(
          'ProfileController: Profile loaded successfully: ${user.value?.name}',
        );
      } else if (response.statusCode == 401) {
        error.value = 'Unauthorized: Please login again';
        print('ProfileController: Unauthorized - token may be invalid');
        // Optionally redirect to login page
        Get.offAllNamed(AppRouts.loginScreen);
      } else {
        error.value = 'Failed to load profile: ${response.statusCode}';
        print(
          'ProfileController: Failed to load profile: ${response.statusCode}',
        );
      }
    } catch (e) {
      error.value = 'Error: $e';
      print('ProfileController: Error fetching profile: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshProfile() async {
    await fetchUserProfile();
  }

  Future<void> loadProfileIfNeeded() async {
    print('ProfileController: loadProfileIfNeeded called');
    if (user.value == null && !isLoading.value) {
      print(
        'ProfileController: User is null and not loading, fetching profile',
      );
      await loadAccessToken();
    } else {
      print('ProfileController: User already loaded or currently loading');
    }
  }

  void clearProfile() {
    user.value = null;
    error.value = '';
  }
}
