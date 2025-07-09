import 'package:get/get.dart';
import 'package:platzi_store_app/view/Home_page/home_page_view.dart';
//import 'package:platzi_store_app/view/home/home_screen/home_screen.dart';
import 'package:platzi_store_app/view/login_page/login_page_view/login_page_view.dart';
import 'package:platzi_store_app/view/sign_up_page/sign_up_view.dart';
import 'core/constant/app_routs.dart';

List<GetPage<dynamic>> routes = [
  GetPage(name: AppRouts.loginScreen, page: () => LoginPage()),
  //  GetPage(name: '/SignUpScreen', page: () => SignUpPage()),
  GetPage(name: AppRouts.homeScreen, page: () => HomePage()),
];
