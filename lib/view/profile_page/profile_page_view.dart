import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../login_page/Login_controller/Auth_controller.dart';
import 'profile_controller.dart';
import '../../core/constant/app_routs.dart';

class ProfilePage extends StatelessWidget {
  final AuthController authController = Get.find<AuthController>();
  final ProfileController profileController = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    // Ensure profile is loaded when page is accessed
    WidgetsBinding.instance.addPostFrameCallback((_) {
      profileController.loadProfileIfNeeded();
    });
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profile',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color(0xFF2980B9),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh, color: Colors.white),
            onPressed: () => profileController.refreshProfile(),
          ),
          IconButton(
            icon: Icon(Icons.bug_report, color: Colors.white),
            onPressed: () {
              print('Debug: Manual profile fetch triggered');
              profileController.fetchUserProfile();
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6DD5FA), Color(0xFF2980B9)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Profile Header
              Container(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Obx(() {
                      if (profileController.isLoading.value) {
                        return CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        );
                      }

                      return profileController.user.value?.avatar.isNotEmpty ==
                              true
                          ? CircleAvatar(
                              radius: 50,
                              backgroundImage: NetworkImage(
                                profileController.user.value!.avatar,
                              ),
                              onBackgroundImageError: (exception, stackTrace) {
                                // Fallback to default avatar if image fails to load
                              },
                            )
                          : CircleAvatar(
                              radius: 50,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.person,
                                size: 60,
                                color: Color(0xFF2980B9),
                              ),
                            );
                    }),
                    SizedBox(height: 16),
                    Obx(() {
                      if (profileController.isLoading.value) {
                        return Text(
                          'Loading...',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        );
                      }

                      return Text(
                        profileController.user.value?.name ?? 'User Profile',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      );
                    }),
                    SizedBox(height: 8),
                    Obx(() {
                      if (profileController.isLoading.value) {
                        return Text(
                          'Loading...',
                          style: TextStyle(fontSize: 16, color: Colors.white70),
                        );
                      }

                      return Text(
                        profileController.user.value?.email ??
                            'user@example.com',
                        style: TextStyle(fontSize: 16, color: Colors.white70),
                      );
                    }),
                    SizedBox(height: 8),
                    Obx(() {
                      if (profileController.user.value?.role != null) {
                        return Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            profileController.user.value!.role.toUpperCase(),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        );
                      }
                      return SizedBox.shrink();
                    }),
                  ],
                ),
              ),

              // Error Message
              Obx(() {
                if (profileController.error.value.isNotEmpty) {
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 20),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.red.withOpacity(0.3)),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.error_outline, color: Colors.red, size: 20),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            profileController.error.value,
                            style: TextStyle(color: Colors.red, fontSize: 14),
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.close, color: Colors.red, size: 20),
                          onPressed: () => profileController.error.value = '',
                        ),
                      ],
                    ),
                  );
                }
                return SizedBox.shrink();
              }),

              SizedBox(height: 20),

              // Profile Options
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildProfileOption(
                      icon: Icons.person_outline,
                      title: 'Edit Profile',
                      subtitle: 'Update your personal information',
                      onTap: () {
                        // TODO: Navigate to edit profile page
                        Get.snackbar(
                          'Info',
                          'Edit Profile feature coming soon!',
                        );
                      },
                    ),
                    _buildDivider(),
                    _buildProfileOption(
                      icon: Icons.security_outlined,
                      title: 'Security',
                      subtitle: 'Change password and security settings',
                      onTap: () {
                        Get.snackbar('Info', 'Security feature coming soon!');
                      },
                    ),
                  ],
                ),
              ),

              SizedBox(height: 30),

              // Logout Button
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20),
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 15),
                  ),
                  onPressed: () async {
                    // Clear stored tokens
                    await authController.logout();
                    profileController.clearProfile();
                    Get.offAllNamed(AppRouts.loginScreen);
                  },
                  child: Text(
                    'Logout',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Color(0xFF2980B9).withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Color(0xFF2980B9), size: 24),
      ),
      title: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Colors.grey[600], fontSize: 14),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: Colors.grey[400],
        size: 16,
      ),
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      indent: 60,
      endIndent: 20,
      color: Colors.grey[300],
    );
  }
}
