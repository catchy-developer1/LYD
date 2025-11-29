import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:locate_your_dentist/api/api.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_bottom_navigation.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:locate_your_dentist/common_widgets/platform_helper.dart';
import 'package:locate_your_dentist/common_widgets/watsapp_utils.dart';
import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';
import 'package:locate_your_dentist/utills/constants.dart';
import 'package:get/get.dart';
import '../../common_widgets/common_widget_all.dart';
import '../../model/lab_equipments_list.dart';

class LabProfile extends StatefulWidget {
  const LabProfile({super.key});

  @override
  State<LabProfile> createState() => _LabProfileState();
}

class _LabProfileState extends State<LabProfile> with SingleTickerProviderStateMixin {
  final loginController =Get.put(LoginController());
  final Map<String, dynamic> labProfile = {
    "imageUrl": "https://example.com/clinic1.jpg",
    "name": "City Health Clinic",
    "description": "Catchy International offers the best in health care to patients who have come to trust the hospital as one of India’s best.  A 1000-bed facility offering superlative treatment in 63 specialities, MIOT proudly lays claim to a team of world-class professionals who use our state-of-the-art infrastructure and cutting-edge technology to heal and give hope to our patients. Consistently adjudged as a leader in healthcare, Catchy International attracts patients from 130 countries who seek our expertise in moving towards wellness",
    "servicesOffered": ["General Checkup", "Vaccination", "Blood Tests"],
    "email": "contact@cityhealth.com",
    "location": "https://www.google.com/maps/dir//Audco+Nagar,+Mount+Poonamallee+Rd,+Jayalakshmi+Nagar,+Kattupakkam,+Chennai,+Tamil+Nadu+600056/@13.0429596,80.0412971,12z/data=!4m8!4m7!1m0!1m5!1m1!1s0x3a52679ed5a99235:0x9769aef608a426e!2m2!1d80.123699!2d13.0429726?entry=ttu&g_ep=EgoyMDI1MTEwMi4wIKXMDSoASAFQAw%3D%3D",
    "mobileNumber": "+918489792275",
    "website": "https://catchytechnologies.com/",
    "address": "T.nagar,Chennai"
  };
  final List<ToothEquipment> equipments = [
    ToothEquipment(
        name: "Dental Mirror",
        price: "\$10",
        imageUrl: "assets/images/Cad_Cam.png"),
    ToothEquipment(
        name: "Scaler",
        price: "\$15",
        imageUrl: "assets/images/dental_implants.jpg"),
    ToothEquipment(
        name: "Forceps",
        price: "\$25",
        imageUrl: "assets/images/Cad_Cam.png"),
    ToothEquipment(
        name: "Suction Tube",
        price: "\$30",
        imageUrl: "assets/images/dental_implants.jpg"),
    ToothEquipment(
        name: "Dental Mirror",
        price: "\$10",
        imageUrl: "assets/images/Cad_Cam.png"),
    ToothEquipment(
        name: "Scaler",
        price: "\$15",
        imageUrl: "assets/images/dental_implants.jpg"),
    ToothEquipment(
        name: "Forceps",
        price: "\$25",
        imageUrl: "assets/images/Cad_Cam.png"),
    ToothEquipment(
        name: "Suction Tube",
        price: "\$30",
        imageUrl: "assets/images/dental_implants.jpg"),
  ];
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this,);
   loginController.getProfileByUserId(Api.userInfo.read('selectUserId')??"", context);
  }
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width;
    return Scaffold(
      body: GetBuilder<LoginController>(
        builder: (controller) {
          return SingleChildScrollView(
            child: SafeArea(
              child: Column(
                children: [
                  SizedBox(height: 15,),
                  if(loginController.userData.isEmpty)
                    Center(child: Text('No data found',style: AppTextStyles.caption(context,fontWeight: FontWeight.normal),),),
                  if(loginController.isLoading)
                    const Center(child: CircularProgressIndicator(color: AppColors.primary,)),
                  if(loginController.userData.isNotEmpty)
                  Column(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            height: size * 0.8,
                            width: double.infinity,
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
                          Positioned(
                              top: 40,
                              left: 20,
                              child: Container(
                                height: size * 0.12,
                                width: size * 0.12,
                                decoration: BoxDecoration(color: AppColors.white,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: IconButton(
                                    onPressed: () => Navigator.pop(context),
                                    icon: const Icon(
                                        Icons.arrow_back_ios, color: Colors.grey),
                                  ),
                                ),
                              )),
                          Positioned(
                            top: 40,
                            right: 20,
                            child: Container(
                                height: size * 0.12,
                                width: size * 0.12,
                                decoration: BoxDecoration(color: AppColors.white,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: IconButton(onPressed: () {
                                    Get.toNamed('/settingPage');
                                  },
                                      icon: const Icon(
                                        Icons.settings, color: AppColors.grey,)),
                                )),
                          ),
                        ],
                      ),
                      Container(
                        width: double.infinity,
                        transform: Matrix4.translationValues(0.0, -30.0, 0.0),
                        padding: const EdgeInsets.all(16),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(topLeft: Radius.circular(50),
                              topRight: Radius.circular(50)),
                        ),
                        child: SingleChildScrollView(
                         // physics: AlwaysScrollableScrollPhysics(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Center(
                                child: Text(
                                  (loginController.userData.first.details["name"]??"").toString()??"",
                                  style: const TextStyle(
                                      fontSize: 22, fontWeight: FontWeight.bold),
                                ),
                              ),
                              const SizedBox(height: 5),
                              SizedBox(
                                height: size*0.08,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    IconButton(onPressed: (){
                                      if(PlatformHelper.platform=='Android'||PlatformHelper.platform=='iOS'){
                                       // Get.toNamed('/webViewProfilePage',arguments: {"url":labProfile['location'].toString(),"clinicName":labProfile['name'].toString()});
                                        Get.toNamed('/webViewProfilePage',arguments: {"url":loginController.userData.first.location.toString()??"","clinicName":loginController.userData.first.details["name"].toString()??""});
                                        debugPrint(labProfile['location']);
                                      }
              
                                    }, icon: Icon(Icons.place,color: AppColors.primary,size: size*0.05,)),
                                    Center(
                                      child: Text(
                                        loginController.userData.isNotEmpty && loginController.userData.first.address != null
                                            ? "${loginController.userData.first.address['state'] ?? ''}, ${loginController.userData.first.address['district'] ?? ''},${loginController.userData.first.address['city'] ?? ''}"
                                            : "",                                      style: const TextStyle(color: Colors.grey),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 10),
                              Padding(
                                padding: const EdgeInsets.all(15.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                  GestureDetector(
                                onTap: (){
                                  if(PlatformHelper.platform=='Android'||PlatformHelper.platform=='iOS'){
                         // debugPrint(labProfile['mobileNumber']);
                          WhatsAppUtils.openWhatsApp(
                           phoneNumber: loginController.userData.first.mobileNumber.toString(),
                            message: "Hi Message From Locate your dentist",
                                  );
                                   }},
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        CircleAvatar(radius: size*0.06,backgroundColor: Colors.white,child: CircleAvatar(radius: size*0.055,backgroundColor:Colors.grey[200],child: Center(child:
                                        IconButton(onPressed: (){
                                         // _launch(labProfile['mobileNumber']??"");
              
              
                                        },icon: Icon(Icons.chat,color: AppColors.primary,size: size*0.06,),),),),),
                                        SizedBox(width: size*0.03,),
                                        Text('Whatsapp',style: AppTextStyles.caption(context,color: AppColors.grey,fontWeight: FontWeight.bold),)
                                      ],
                                    ),
                                  ),
                                    SizedBox(width: size*0.1,),
              
                                    GestureDetector(
                                      onTap: (){
                                        labProfile['web'].toString();
                                        if(PlatformHelper.platform=='Android'||PlatformHelper.platform=='iOS') {
                                          Get.toNamed('/webViewProfilePage', arguments: {
                                            "url": labProfile['website'].toString(),
                                            "clinicName": loginController.userData.first.details['name']??"".toString()
                                          });
                                        }
                                      },
                                      child: Column(
                                        children: [
                                          CircleAvatar(radius: size*0.06,backgroundColor: Colors.white,child: CircleAvatar(radius: size*0.055,backgroundColor:Colors.grey[200],child: Center(child:
                                          IconButton(onPressed: (){
                                            labProfile['web'].toString();
                                            if(PlatformHelper.platform=='Android'||PlatformHelper.platform=='iOS') {
                                              Get.toNamed('/webViewProfilePage', arguments: {
                                                "url": labProfile['website'].toString(),
                                                "clinicName": loginController.userData.first.details['name']??"".toString()
                                              });
                                            }
                                              },icon: Icon(Icons.web,color: AppColors.primary,size: size*0.06,),),),),),
                                          Text('Website',style: AppTextStyles.caption(context,color: AppColors.grey,fontWeight: FontWeight.bold),)
              
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: size*0.1,),
              
                                    GestureDetector(
                                      onTap: (){
                                        launchCall(loginController.userData.first.mobileNumber.toString()??"");
              
                                      },
                                      child: Column(
                                        children: [
                                          CircleAvatar(radius: size*0.06,backgroundColor: Colors.white,child: CircleAvatar(radius: size*0.055,backgroundColor:Colors.grey[200],child: Center(child:
                                          IconButton(onPressed: (){
                                            launchCall(loginController.userData.first.mobileNumber.toString()??"");
              
                                          },
                                            icon: Icon(Icons.call,color: AppColors.primary,size: size*0.06,),),),),),
                                          Text('Call',style: AppTextStyles.caption(context,color: AppColors.grey,fontWeight: FontWeight.bold),)
              
                                        ],
                                      ),
                                    )
              
              
                                  ],),
                              ),
                              const SizedBox(height: 10),
              
                              const Align(
                                alignment: Alignment.topLeft,
                                child: Text(
                                    "Description",
                                    textAlign: TextAlign.center,softWrap: true,
                                    style: TextStyle(
                                        color: AppColors.black,fontWeight: FontWeight.bold)
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text( loginController.userData.first.details["description"]??"A dental clinic provides comprehensive oral health care services, including routine check-ups, teeth cleaning, preventive care, restorative treatments, and cosmetic dentistry. The clinic is dedicated to maintaining healthy smiles through modern equipment, skilled professionals, and a comfortable, patient-friendly environment.",
                              ),
                              const SizedBox(height: 20),
              
                              TabBar(
                                controller: _tabController,
                                labelColor: AppColors.black,
                                unselectedLabelColor: Colors.black,
                                unselectedLabelStyle: AppTextStyles.caption(
                                    context, fontWeight: FontWeight.bold),
                                tabs: const [
                                  Tab(text: 'Our Products'),
                                  Tab(text: 'Certification'),
                                ],
                              ),
              
                                SizedBox(
                                height: MediaQuery.of(context).size.height * 0.7,
                                child: TabBarView(
                                  controller: _tabController,
                                  children: [
                                    // Products List
                                    ListView.builder(
                                        itemCount: equipments.length,
                                       shrinkWrap: true,
                                        physics: const NeverScrollableScrollPhysics(),
                                        itemBuilder: (BuildContext context, int index) {
                                          return Padding(
                                            padding: const EdgeInsets.all(10.0),
                                            child: SizedBox(
                                              height: size * 0.14,
                                              width: double.infinity,
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment
                                                    .spaceBetween,
                                                crossAxisAlignment: CrossAxisAlignment
                                                    .center,
                                                children: [
                                                  Column(
                                                      crossAxisAlignment: CrossAxisAlignment
                                                          .start,
                                                      mainAxisAlignment: MainAxisAlignment
                                                          .center,
                                                      children: [
                                                        Text(equipments[index].name,
                                                          style: AppTextStyles.subtitle(
                                                              context,
                                                              color: AppColors.black),),
                                                        Text(
                                                          "Price Starts from ${equipments[index]
                                                              .price}",
                                                          style: AppTextStyles.caption(
                                                              context,
                                                              color: AppColors.grey),)
              
                                                      ]),
                                                  ClipRRect(
                                                    borderRadius: BorderRadius.circular(8),
                                                    child: Image.asset(
                                                      //"assets/images/doctor1.jpg",
                                                      equipments[index].imageUrl,
                                                      height: size * 0.3,
                                                      width: size * 0.15,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 16),
                                                ],
                                              ),
                                            ),
                                          );
                                        }),
                                    ListView.builder(
                                        itemCount: 2,
                                        shrinkWrap: true,
                                        physics: const NeverScrollableScrollPhysics(),
                                        itemBuilder: (BuildContext context, int index) {
                                          return Padding(
                                            padding: const EdgeInsets.all(10.0),
                                            child:
                                            GestureDetector(
                                              onTap: () {
                                                Get.toNamed('/viewImagePage');
                                              },
                                              child: Container(
                                                height: size * 0.65,
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(30),),
                                                child: Column(
                                                  children: [
                                                    Text(
                                                        "Dental Lab Certificate",
                                                        //labProfile['address'].toString(),
                                                        // "Catchy Dental Clinic",
                                                        textAlign: TextAlign.center,
                                                        style: AppTextStyles.caption(
                                                            context, color: AppColors.black)
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.all(10.0),
                                                      child: ClipRRect(
                                                        borderRadius: BorderRadius.circular(
                                                            20),
                                                        child: Image.asset(
                                                          'assets/images/ISO_certificate.jpg',
                                                          //'assets/images/Dental_clinic.jpg',
                                                          height: size * 0.5,
                                                          width: double.infinity,
                                                          fit: BoxFit.fill,),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),);
                                        })
                                    // Certification
                                    // const Center(
                                    //   child: Text("Lab Certificates here"),
                                    // ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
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