import 'package:flutter/material.dart';
import 'package:get/get.dart';


class SignUpPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold

      (


      backgroundColor: Colors.transparent,
      // body: Container(
      //   decoration: BoxDecoration(
      //     gradient: LinearGradient(
      //       colors: [Color(0xFFB2FEFA), Color(0xFF0ED2F7)],
      //       begin: Alignment.topLeft,
      //       end: Alignment.bottomRight,
      //     ),
      //   ),
      //   child: Center(
      //     child: SingleChildScrollView(
      //       child: Card(
      //         shape: RoundedRectangleBorder(
      //           borderRadius: BorderRadius.circular(20),
      //         ),
      //         elevation: 8,
      //         margin: EdgeInsets.symmetric(horizontal: 24),
      //         child: Padding(
      //           padding: const EdgeInsets.all(24.0),
      //           child: Column(
      //             mainAxisSize: MainAxisSize.min,
      //             children: [
      //               Icon(
      //                 Icons.person_add_alt_1,
      //                 size: 64,
      //                 color: Color(0xFF0ED2F7),
      //               ),
      //               SizedBox(height: 16),
      //               Text(
      //                 'Create Account',
      //                 style: TextStyle(
      //                   fontSize: 24,
      //                   fontWeight: FontWeight.bold,
      //                   color: Color(0xFF0ED2F7),
      //                 ),
      //               ),
      //               SizedBox(height: 24),
      //               GetBuilder<SignUpController>(
      //                 init: SignUpController(),
      //                 builder: (controller) => Column(
      //                   children: [
      //                     TextField(
      //                       decoration: InputDecoration(
      //                         labelText: 'Email',
      //                         prefixIcon: Icon(Icons.email_outlined),
      //                         border: OutlineInputBorder(
      //                           borderRadius: BorderRadius.circular(12),
      //                         ),
      //                       ),
      //                       onChanged: (value) =>
      //                           controller.email.value = value,
      //                     ),
      //                     SizedBox(height: 16),
      //                     TextField(
      //                       decoration: InputDecoration(
      //                         labelText: 'Password',
      //                         prefixIcon: Icon(Icons.lock_outline),
      //                         border: OutlineInputBorder(
      //                           borderRadius: BorderRadius.circular(12),
      //                         ),
      //                       ),
      //                       obscureText: true,
      //                       onChanged: (value) =>
      //                           controller.password.value = value,
      //                     ),
      //                     SizedBox(height: 16),
      //                     TextField(
      //                       decoration: InputDecoration(
      //                         labelText: 'Confirm Password',
      //                         prefixIcon: Icon(Icons.lock_outline),
      //                         border: OutlineInputBorder(
      //                           borderRadius: BorderRadius.circular(12),
      //                         ),
      //                       ),
      //                       obscureText: true,
      //                       onChanged: (value) =>
      //                           controller.confirmPassword.value = value,
      //                     ),
      //                     SizedBox(height: 24),
      //                     Obx(
      //                       () => controller.isLoading.value
      //                           ? CircularProgressIndicator()
      //                           : SizedBox(
      //                               width: double.infinity,
      //                               child: ElevatedButton(
      //                                 style: ElevatedButton.styleFrom(
      //                                   backgroundColor: Color(0xFF0ED2F7),
      //                                   shape: RoundedRectangleBorder(
      //                                     borderRadius: BorderRadius.circular(
      //                                       12,
      //                                     ),
      //                                   ),
      //                                   padding: EdgeInsets.symmetric(
      //                                     vertical: 14,
      //                                   ),
      //                                 ),
      //                                 onPressed: controller.signUp,
      //                                 child: Text(
      //                                   'Sign Up',
      //                                   style: TextStyle(fontSize: 16),
      //                                 ),
      //                               ),
      //                             ),
      //                     ),
      //                     SizedBox(height: 16),
      //                     TextButton(
      //                       onPressed: () => Get.back(),
      //                       child: Text(
      //                         'Already have an account? Login',
      //                         style: TextStyle(color: Color(0xFF0ED2F7)),
      //                       ),
      //                     ),
      //                   ],
      //                 ),
      //               ),
      //             ],
      //           ),
      //         ),
      //       ),
      //     ),
      //   ),
      // ),
    );


  }
}
