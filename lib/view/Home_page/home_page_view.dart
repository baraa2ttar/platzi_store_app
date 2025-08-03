import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../login_page/Login_controller/Auth_controller.dart';
import '../../core/constant/app_routs.dart';
import '../../controllers/product_controller.dart';
import '../widgets/welcome_section.dart';
import '../widgets/category_list.dart';
import '../widgets/product_grid.dart';
import '../widgets/app_drawer.dart';

class HomePage extends StatelessWidget {
  final AuthController authController = Get.find<AuthController>();
  final ProductController productController = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Home',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color(0xFF2980B9),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_outlined, color: Colors.white),
            onPressed: () {
              Get.snackbar('Info', 'Notifications coming soon!');
            },
          ),
        ],
      ),
      drawer: AppDrawer(),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6DD5FA), Color(0xFF2980B9)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: RefreshIndicator(
          onRefresh: () async {
            productController.refreshProducts();
          },
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Section
                WelcomeSection(),

                SizedBox(height: 30),

                // Categories Section
                CategoryList(),

                SizedBox(height: 30),

                // Products Grid
                ProductGrid(),

                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
