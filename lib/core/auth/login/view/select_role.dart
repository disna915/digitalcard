import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../../widgets/button_widget.dart';
class SelectRole extends StatelessWidget {
  const SelectRole({super.key});
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 300,),
           // Padding(
           //   padding: const EdgeInsets.all(10.0),
           //   child: Container(height: 300,
           //   width: MediaQuery.of(context).size.width,
           //     decoration: BoxDecoration(
           //       borderRadius: BorderRadius.circular(15)
           //     ),
           //     child: Image.asset(AppAssets.digitalCard),
           //   ),
           // ),
            RoundedButton(title: 'Company Admin',
              onTap: () {
                Get.toNamed('/loginScreen');
                // your action
              },
            ),
            const SizedBox(height: 20,),
            RoundedButton(title: 'Super Admin',
              onTap: () {
                Get.toNamed('adminLoginScreen');
                // your action
              },
            ),
            const SizedBox(height: 20,),
            RoundedButton(title: 'Manager',
              onTap: () {
                Get.toNamed('/loginScreen');
                // your action
              },
            ),
            const SizedBox(height: 20,),
            RoundedButton(title: 'Employee',
              onTap: () {
                Get.toNamed('/loginScreen');

                // your action
              },
            ),
          ],
        ),
      ),
    );
  }
}
