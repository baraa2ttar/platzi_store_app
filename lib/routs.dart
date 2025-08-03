import 'package:get/get.dart';
import 'package:platzi_store_app/view/Home_page/home_page_view.dart';
//import 'package:platzi_store_app/view/home/home_screen/home_screen.dart';
import 'package:platzi_store_app/view/login_page/login_page_view/login_page_view.dart';
import 'package:platzi_store_app/view/sign_up_page/sign_up_view.dart';
import 'package:platzi_store_app/view/profile_page/profile_page_view.dart';
import 'package:platzi_store_app/view/product_details_page/product_details_view.dart';
import 'package:platzi_store_app/view/splash_screen/splash_screen.dart';
import 'core/constant/app_routs.dart';

List<GetPage<dynamic>> routes = [
  GetPage(name: AppRouts.splashScreen, page: () => SplashScreen()),
  GetPage(name: AppRouts.loginScreen, page: () => LoginPage()),
  GetPage(name: AppRouts.signUpScreen, page: () => SignUpPage()),
  GetPage(name: AppRouts.homeScreen, page: () => HomePage()),
  GetPage(name: AppRouts.profileScreen, page: () => ProfilePage()),
  GetPage(
    name: AppRouts.productDetailsScreen,
    page: () => ProductDetailsPage(productSlug: Get.parameters['slug'] ?? ''),
  ),
];
