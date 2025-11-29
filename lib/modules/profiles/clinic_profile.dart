import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:locate_your_dentist/common_widgets/common_widget_all.dart';
import 'package:locate_your_dentist/common_widgets/custom_toast.dart';
import 'package:locate_your_dentist/common_widgets/platform_helper.dart';
import 'package:locate_your_dentist/common_widgets/watsapp_utils.dart';
import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';
import 'package:locate_your_dentist/utills/constants.dart';
import '../../api/api.dart';
import '../../common_widgets/common_bottom_navigation.dart';
import 'package:get/get.dart';

class ClinicProfile extends StatefulWidget {
  const ClinicProfile({super.key});

  @override
  State<ClinicProfile> createState() => _ClinicProfileState();
}


class _ClinicProfileState extends State<ClinicProfile> {
  final loginController=Get.put(LoginController());
  final Map<String, dynamic> clinicProfile = {
    "imageUrl": "https://example.com/clinic1.jpg",
    "name": "City Health Clinic",
    "description":   "Catchy International offers the best in health care to patients who have come to trust the hospital as one of India’s best.  A 1000-bed facility offering superlative treatment in 63 specialities, MIOT proudly lays claim to a team of world-class professionals who use our state-of-the-art infrastructure and cutting-edge technology to heal and give hope to our patients. Consistently adjudged as a leader in healthcare, Catchy International attracts patients from 130 countries who seek our expertise in moving towards wellness",
    "servicesOffered": ["General Checkup", "Vaccination", "Blood Tests"],
    "email": "contact@cityhealth.com",
    "location": "https://www.google.com/maps/dir//Audco+Nagar,+Mount+Poonamallee+Rd,+Jayalakshmi+Nagar,+Kattupakkam,+Chennai,+Tamil+Nadu+600056/@13.0429596,80.0412971,12z/data=!4m8!4m7!1m0!1m5!1m1!1s0x3a52679ed5a99235:0x9769aef608a426e!2m2!1d80.123699!2d13.0429726?entry=ttu&g_ep=EgoyMDI1MTEwMi4wIKXMDSoASAFQAw%3D%3D",
    "mobileNumber": "+918489792275",
    "website":"https://catchytechnologies.com/"
  };
  @override
  void initState() {
     //Api.userInfo.read('selectUserId')=="admin"|| Api.userInfo.read('selectUserId')=="superAdmin"? loginController.getProfileByUserId(Api.userInfo.read('selectUserId'), context):loginController.getProfileByUserId(Api.userInfo.read('userId'), context);
      //loginController.getProfileByUserId(Api.userInfo.read('selectUserId')??"", context);
     super.initState();
  }
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width;
    String editUserId=loginController.userData.isNotEmpty?loginController.userData.first.userId.toString():"";
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
            loginController.userData.isNotEmpty
                ? "${loginController.userData.first.userType.split(" ").last} Profile"
                : "Profile",
          style: AppTextStyles.headline(context,color: AppColors.black),),automaticallyImplyLeading: true,iconTheme: IconThemeData(color: AppColors.black,size: size*0.05),
      actions: [
        if(Api.userInfo.read('userType')=='admin'||Api.userInfo.read('userType')=='superAdmin'||Api.userInfo.read('userId')==editUserId)
        GestureDetector(
        onTap: (){
          loginController.getProfileByUserId(loginController.userData.first.userId??"", context);
          Get.toNamed('/clinicEditProfile');
          //Get.toNamed('/clinicEditProfile',arguments: {"userId":loginController.userData.first.userId??""});
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.edit,color: AppColors.primary,size: size*0.05,),
            SizedBox(height: size * 0.03),
            Text('Edit',style: TextStyle(color: AppColors.primary,fontSize: size*0.04,fontWeight: FontWeight.bold),)
          ],
        ),
      ),]
      ),

    body: GetBuilder<LoginController>(
      builder: (controller) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                if(loginController.userData.isEmpty)
                  Center(child: Text('No data found',style: AppTextStyles.caption(context,fontWeight: FontWeight.normal),),),
                if(loginController.isLoading)
                  const CircularProgressIndicator(color: AppColors.primary,),
                if(loginController.userData.isNotEmpty)
                 Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  Container(
                    height: size*0.75,
                    width: double.infinity,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(30),),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: loginController.userData.first.images != null &&
                          loginController.userData.first.images.isNotEmpty
                          ? Image.network(
                        AppConstants.baseUrl + loginController.userData.first.images[0],
                        //height: size * 0.8,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Image.asset(
                            'assets/images/Dental_clinic.jpg',
                            fit: BoxFit.cover,
                          );
                        },
                      )
                          : Image.asset(
                        'assets/images/Dental_clinic.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                    SizedBox(height: size*0.02,),

                Center(
                  child: Text(
                      loginController.userData.first.userType??"",
                      // "Dental Clinic",
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body(
                        context,)
                  ),),
                    SizedBox(height: size*0.01,),

                    Center(
                      child: Text(
                     (loginController.userData.first.details["name"]??"").toString()??"",
                        // "Catchy Dental Clinic",
                          textAlign: TextAlign.center,
                          style: AppTextStyles.headline(
                            context,)
                      ),),
                    SizedBox(height: size*0.005,),
                    Center(
                      child: Text(
                        loginController.userData.isNotEmpty && loginController.userData.first.address != null
                            ? "${loginController.userData.first.address['state'] ?? ''}, ${loginController.userData.first.address['district'] ?? ''},${loginController.userData.first.address['city'] ?? ''}"
                            : "",  style: const TextStyle(color: Colors.grey),
                      ),
                    ),
                    SizedBox(height: size*0.02,),

                    if( loginController.userData.first.name.isNotEmpty)
                    Center(
                      child: Text(
                          "Doctor Name: Dr.${loginController.userData.first.name.toString()??""}",
                          // "Catchy Dental Clinic",
                          textAlign: TextAlign.center,
                          style: AppTextStyles.caption(
                            context,fontWeight: FontWeight.bold)
                      ),
                    ),
                    SizedBox(height: size*0.02,),

                    if(loginController.userData.first.location.toString().isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: SizedBox(
                        width: size * 0.6,
                        height: size * 0.12,
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            clinicProfile['location'].toString();
                            if(PlatformHelper.platform=='Android'||PlatformHelper.platform=='iOS'){
                              Get.toNamed('/webViewProfilePage',arguments: {"url":loginController.userData.first.location.toString()??"","clinicName":loginController.userData.first.details["name"].toString()??""});
                              debugPrint('ghh${clinicProfile['website']??""}');
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            backgroundColor: AppColors.primary,
                            elevation: 3,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          ),
                          icon: Icon(
                            Icons.place,
                            color: AppColors.white,
                            size: size * 0.06,
                          ),
                          label: Text(
                            'View Location',
                            style: AppTextStyles.caption(
                              context,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: size*0.02,),
                  ],
                ),

                    Center(
                      child: Text(
                        "${loginController.userData.first.details["services"]??""}",
                        //"Preventive Care and Diagonostic Services,Restorative Treatments,Cosmetic dentistry",
                          textAlign: TextAlign.center,softWrap: true,
                          style: AppTextStyles.caption(
                            context,fontWeight: FontWeight.normal)
                      ),),
                    SizedBox(height: size*0.02,),

                    Container(
                      height: size*0.18,
                      width: double.infinity,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10,),border: Border.all(color: AppColors.grey,width: 0.8)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: GestureDetector(
                            onTap: (){
                              // clinicProfile['web'].toString();
                              if(PlatformHelper.platform=='Android'||PlatformHelper.platform=='iOS'){
                                debugPrint(clinicProfile['mobileNumber']??"");
                                WhatsAppUtils.openWhatsApp(
                                  phoneNumber: loginController.userData.first.mobileNumber.toString(),
                                  //clinicProfile['mobileNumber'].toString(),
                                  message: "Hi Message From Locate your dentist",
                                );
                              }
                            },
                            child: Row(
                              //crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Center(child: Icon(Icons.chat,color: AppColors.primary,size: size*0.06,)),
                                SizedBox(width: size*0.02,),
                                Center(child: Text('Whatsapp',style:AppTextStyles.subtitle(context,color: AppColors.primary),))
                              ],
                            ),
                          ),
                        ),
                        const VerticalDivider(
                          color: Colors.grey,
                          thickness: 1,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: GestureDetector(
                            onTap: (){
                              //clinicProfile['web'].toString();
                              if(PlatformHelper.platform=='Android'||PlatformHelper.platform=='iOS'){
                              Get.toNamed('/webViewProfilePage',arguments: {"url":loginController.userData.first.details["website"]??"".toString()??"","clinicName":clinicProfile['name']??"".toString()});
                              debugPrint(clinicProfile['website']);
                           if(loginController.userData.first.details["website"]??"".toString().isEmpty||loginController.userData.first.details["website"]??"".toString()==null){
                             showCustomToast(context,  "Website error",backgroundColor: AppColors.secondary);

                           }
                              }
                            },
                            child: Row(
                              //crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Center(child: Icon(Icons.public,color: AppColors.primary,size: size*0.06,)),
                                SizedBox(width: size*0.02,),
                                Center(child: Text('Web',style:AppTextStyles.subtitle(context,color: AppColors.primary),))
                              ],
                            ),
                          ),
                        ),
                        const VerticalDivider(
                          color: Colors.grey,
                          thickness: 1,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: GestureDetector(
                            onTap: (){
                             // launchCall(clinicProfile['mobileNumber']??"");
                              launchCall(loginController.userData.first.mobileNumber.toString()??"");
                            },
                            child: Row(
                              //crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Center(child: Icon(Icons.call,color: AppColors.primary,size: size*0.06,)),
                                SizedBox(width: size*0.02,),
                                Center(child: Text('Call',style:AppTextStyles.subtitle(context,color: AppColors.primary),))
                              ],
                            ),
                          ),
                        )
                      ],
                    ),

                    ),
                    SizedBox(height: size*0.02,),

                    const Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                          "Description",
                          textAlign: TextAlign.center,softWrap: true,
                          style: TextStyle(
                            color: AppColors.black,fontWeight: FontWeight.bold)
                      ),
                    ),
                    Center(
                      child: Text(
                        loginController.userData.first.details["description"]??"A dental clinic provides comprehensive oral health care services, including routine check-ups, teeth cleaning, preventive care, restorative treatments, and cosmetic dentistry. The clinic is dedicated to maintaining healthy smiles through modern equipment, skilled professionals, and a comfortable, patient-friendly environment.",
                        //clinicProfile['description'].toString(),
                          //"Catchy International offers the best in health care to patients who have come to trust the hospital as one of India’s best.  A 1000-bed facility offering superlative treatment in 63 specialities, MIOT proudly lays claim to a team of world-class professionals who use our state-of-the-art infrastructure and cutting-edge technology to heal and give hope to our patients. Consistently adjudged as a leader in healthcare, Catchy International attracts patients from 130 countries who seek our expertise in moving towards wellness",
                          softWrap: true,
                          style: AppTextStyles.caption(
                            context,color: AppColors.black,fontWeight: FontWeight.normal)
                      ),),
                    SizedBox(height: size*0.02,),
                  ],
                ),
              ],
            ),
          ),
        );
      }
    ),
      bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),
    );
  }
}
