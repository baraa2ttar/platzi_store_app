import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../login_page/Login_controller/Auth_controller.dart';
import '../profile_page/profile_page_view.dart';
import '../profile_page/profile_controller.dart';
import '../../../core/constant/app_routs.dart';

class AppDrawer extends StatelessWidget {
  final AuthController authController = Get.find<AuthController>();
  final ProfileController profileController = Get.find<ProfileController>();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6DD5FA), Color(0xFF2980B9)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Drawer Header
            _buildDrawerHeader(),

            // Drawer Menu Items
            _buildDrawerItem(
              icon: Icons.home_outlined,
              title: 'Home',
              onTap: () {
                Get.back(); // Close drawer
              },
            ),
            _buildDrawerItem(
              icon: Icons.person_outline,
              title: 'Profile',
              onTap: () {
                Get.back(); // Close drawer
                Get.toNamed(AppRouts.profileScreen);
              },
            ),
            _buildDrawerItem(
              icon: Icons.shopping_cart_outlined,
              title: 'Shop',
              onTap: () {
                Get.back();
                Get.snackbar('Info', 'Shop feature coming soon!');
              },
            ),
            _buildDrawerItem(
              icon: Icons.favorite_outline,
              title: 'Favorites',
              onTap: () {
                Get.back();
                Get.snackbar('Info', 'Favorites feature coming soon!');
              },
            ),
            _buildDrawerItem(
              icon: Icons.history,
              title: 'Order History',
              onTap: () {
                Get.back();
                Get.snackbar('Info', 'Order History feature coming soon!');
              },
            ),
            _buildDrawerItem(
              icon: Icons.settings_outlined,
              title: 'Settings',
              onTap: () {
                Get.back();
                Get.snackbar('Info', 'Settings feature coming soon!');
              },
            ),
            _buildDrawerItem(
              icon: Icons.help_outline,
              title: 'Help & Support',
              onTap: () {
                Get.back();
                Get.snackbar('Info', 'Help & Support feature coming soon!');
              },
            ),

            Divider(color: Colors.white30, height: 1),

            _buildDrawerItem(
              icon: Icons.logout,
              title: 'Logout',
              onTap: () async {
                Get.back();
                await authController.logout();
                profileController.clearProfile();
                Get.offAllNamed(AppRouts.loginScreen);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerHeader() {
    return DrawerHeader(
      decoration: BoxDecoration(color: Colors.transparent),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() {
            return profileController.user.value?.avatar.isNotEmpty == true
                ? CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(
                      profileController.user.value!.avatar,
                    ),
                    onBackgroundImageError: (exception, stackTrace) {
                      // Fallback to default avatar if image fails to load
                    },
                  )
                : CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 35,
                      color: Color(0xFF2980B9),
                    ),
                  );
          }),
          SizedBox(height: 10),
          Obx(() {
            return Text(
              profileController.user.value?.name ??
                  (authController.email.value.isNotEmpty
                      ? authController.email.value
                      : 'User'),
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            );
          }),
          SizedBox(height: 5),
          Text(
            'Welcome to Platzi Store',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.white, size: 24),
      title: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }
}
