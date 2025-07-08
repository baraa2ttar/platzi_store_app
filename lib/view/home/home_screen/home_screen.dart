

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../home_controller/home_controller.dart';

class HomeScreen extends StatelessWidget {

  //HomeController controller =   Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Counter')),
      body: GetBuilder(
        init: HomeController(),
        builder: (controller) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child:  Text(
                    'Count: ${controller.count}',
                    style: TextStyle(fontSize: 30),
                  )
            ),
            Row(
              mainAxisAlignment:MainAxisAlignment.center,
              spacing: 10,
              children: [
                IconButton(onPressed:controller.increment, icon: Icon(Icons.add)),
                IconButton(onPressed: controller.decrement, icon: Icon(Icons.remove))
              ],
            ),
            IconButton( onPressed:() => Get.back(), icon: Icon(Icons.arrow_forward)),
          ],
        ),
      ),
    );
  }
}
