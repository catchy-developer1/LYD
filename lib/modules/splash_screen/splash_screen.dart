import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:get/get.dart';
import 'package:locate_your_dentist/modules/splash_screen/splash_contoller.dart';

class SplashScreen extends StatelessWidget {
  final splashController=Get.put(SplashController());
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.primary, AppColors.primary
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                'assets/images/Dental_clinic.jpg',
                width: size*0.5,
                height: size*0.4,
              ),
            ),
            const SizedBox(height: 20,),
            Text("Locate Your Dentist",style:TextStyle(fontSize: size*0.055,fontWeight: FontWeight.bold,color: AppColors.white),),
          ],
        ),
      ),
    );
  }
}
