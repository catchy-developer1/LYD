import 'package:flutter/material.dart';
import 'package:locate_your_dentist/api/api.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_container.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:locate_your_dentist/model/doctor_list.dart';
import 'package:get/get.dart';
import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';
import 'package:locate_your_dentist/utills/constants.dart';
import '../../common_widgets/common_bottom_navigation.dart';
import '../../common_widgets/common_drawer.dart';
import '../../common_widgets/common_textfield.dart';
import '../../common_widgets/custom_toast.dart';
import 'package:url_launcher/url_launcher.dart';

class PatientDashboard extends StatefulWidget {
  const PatientDashboard({super.key});
  @override
  State<PatientDashboard> createState() => _PatientDashboardState();
}
class _PatientDashboardState extends State<PatientDashboard> {
  int currentIndex=0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final loginController=Get.put(LoginController());
  String? selectedPlace;
  String? selectedDistrict;
  String? selectedArea;

  final List<Doctor> doctors = [
    Doctor(
      name: "Dr. Sarah",
      hospitalName: "Well Care Hospital",
      location: "Chennai",
      imageUrl: "assets/images/hospital.jpg",
      specialisation: "Orthodontics, Oral Surgery",
      doctorImages:"assets/images/doctor1.jpg",
      isFavorite: true,
    ),
    Doctor(
      name: "Dr. John",
      hospitalName: "Dental Care Clinic",
      location: "Mumbai",
      imageUrl: "assets/images/hospital2.png",
      doctorImages:"assets/images/doctor2.png",
      specialisation: "Dental Implants, Root Canal",
    ),
    Doctor(
      name: "Dr. Priya",
      hospitalName: "Smile Dental Center",
      location: "Delhi",
      imageUrl: "assets/images/Dental_clinic.jpg",
      specialisation: "Cosmetic Dentistry, Teeth Whitening",
      doctorImages:"assets/images/doctor4.jpg",
    ),
    Doctor(
      name: "Dr. David",
      hospitalName: "Healthy Smile Clinic",
      location: "Bangalore",
      imageUrl: "assets/images/Dental_clinic.jpg",
      specialisation: "Pediatric Dentistry",
      doctorImages:"assets/images/doctor5.jpg",
    ),
    Doctor(
      name: "Dr. Mike",
      hospitalName: "Care Dental Hospital",
      location: "Hyderabad",
      imageUrl: "assets/images/hospital2.png",
      specialisation: "General Dentistry, Oral Surgery",
      doctorImages:"assets/images/doctor5.jpg",
    ),
  ];
  @override
  void initState(){
    super.initState();
    String userType=Api.userInfo.read('userType');
    loginController.getProfileDetails(userType, '', '', '','', context);
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width;
    return  Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFEEEEEE),
      appBar: AppBar(title: Text('Welcome',style: AppTextStyles.headline(context),),automaticallyImplyLeading: false,
      actions:[ IconButton(icon:Icon(Icons.notifications_none,color: AppColors.black,size:size*0.08 ,),onPressed: (){
        Get.toNamed('/notificationPage');
      },)],
      ),
      // drawer: SizedBox(
      //   width: size * 0.8,
      //   child: Padding(
      //     padding: const EdgeInsets.all(12.0),
      //     child: Drawer(
      //       shape: const RoundedRectangleBorder(
      //         borderRadius: BorderRadius.only(
      //           topRight: Radius.circular(25),
      //           bottomRight: Radius.circular(25),
      //         ),
      //       ),
      //       child: Container(
      //         decoration: BoxDecoration(
      //           gradient: LinearGradient(
      //             colors: [Colors.white, Colors.grey.shade100],
      //             begin: Alignment.topCenter,
      //             end: Alignment.bottomCenter,
      //           ),
      //         ),
      //         child: ListView(
      //           padding: const EdgeInsets.all(16.0),
      //           children: [
      //             Container(
      //               padding: const EdgeInsets.symmetric(vertical: 20),
      //               decoration: BoxDecoration(
      //                 color: AppColors.primary.withOpacity(0.9),
      //                 borderRadius: BorderRadius.circular(16),
      //                 boxShadow: [
      //                   BoxShadow(
      //                     color: AppColors.primary.withOpacity(0.3),
      //                     blurRadius: 6,
      //                     offset: const Offset(0, 4),
      //                   ),
      //                 ],
      //               ),
      //               child: Center(
      //                 child: Text(
      //                   '🔍 Filters',
      //                   style: AppTextStyles.body(
      //                     context,
      //                     color: AppColors.white,
      //                   ),
      //                 ),
      //               ),
      //             ),
      //
      //             const SizedBox(height: 24),
      //
      //             Text(
      //               'Select State',
      //               style: AppTextStyles.body(
      //                 context,
      //                   color: AppColors.black,fontWeight: FontWeight.bold
      //               ),
      //             ),
      //             const SizedBox(height: 8),
      //             CustomDropdownField(
      //               hint: "Choose State",
      //               icon: Icons.location_city,
      //               fillColor: Colors.grey[100],
      //               borderColor: AppColors.grey,
      //               items: const ["Chennai", "Bangalore", "Mumbai"],
      //               selectedValue: selectedPlace,
      //               onChanged: (value) {
      //                 setState(() => selectedPlace = value);
      //               },
      //             ),
      //
      //             SizedBox(height: size*0.01),
      //
      //             Text(
      //               'Select District',
      //               style: AppTextStyles.caption(
      //                 context,
      //                 color: AppColors.black,fontWeight: FontWeight.bold
      //               ),
      //             ),
      //             const SizedBox(height: 8),
      //             CustomDropdownField(
      //               hint: "Choose District",
      //               icon: Icons.map,
      //               fillColor: Colors.grey[100],
      //               borderColor: AppColors.grey,
      //               items: const ["Kanchipuram", "Thiruvalluvar", "Chengalpattu"],
      //               selectedValue: selectedDistrict,
      //               onChanged: (value) {
      //                 setState(() => selectedDistrict = value);
      //               },
      //             ),
      //
      //              SizedBox(height: size*0.01),
      //             Text(
      //               'Select Area',
      //               style: AppTextStyles.caption(
      //                 context,
      //                   color: AppColors.black,fontWeight: FontWeight.bold
      //               ),
      //             ),
      //             const SizedBox(height: 8),
      //             CustomDropdownField(
      //               hint: "Choose Area",
      //               icon: Icons.place_outlined,
      //               fillColor: Colors.grey[100],
      //               borderColor: AppColors.grey,
      //               items: const ["T Nagar", "Velachery", "Anna Nagar"],
      //               selectedValue: selectedArea,
      //               onChanged: (value) {
      //                 setState(() => selectedArea = value);
      //               },
      //             ),
      //
      //             const SizedBox(height: 30),
      //            // const Divider(thickness: 1),
      //             Row(
      //               children: [
      //                 Expanded(
      //                   child: ElevatedButton.icon(
      //                     style: ElevatedButton.styleFrom(
      //                       backgroundColor: AppColors.primary,
      //                       shape: RoundedRectangleBorder(
      //                         borderRadius: BorderRadius.circular(10),
      //                       ),
      //                       padding: const EdgeInsets.symmetric(vertical: 12),
      //                     ),
      //                     onPressed: () {
      //                       Get.toNamed('/filterResultPage');
      //                       //Navigator.pop(context);
      //                     },
      //                     icon: const Icon(Icons.check_circle_outline, color: Colors.white),
      //                     label: Text(
      //                       'Apply',
      //                       style: AppTextStyles.body(context,
      //                           color: AppColors.white, fontWeight: FontWeight.bold),
      //                     ),
      //                   ),
      //                 ),
      //                 const SizedBox(width: 12),
      //                 Expanded(
      //                   child: ElevatedButton.icon(
      //                     style: ElevatedButton.styleFrom(
      //                       backgroundColor: Colors.grey.shade300,
      //                       foregroundColor: AppColors.black,
      //                       shape: RoundedRectangleBorder(
      //                         borderRadius: BorderRadius.circular(10),
      //                       ),
      //                       padding: const EdgeInsets.symmetric(vertical: 12),
      //                     ),
      //                     onPressed: () {
      //                       setState(() {
      //                         selectedPlace = null;
      //                         selectedDistrict = null;
      //                         selectedArea = null;
      //                       });
      //                     },
      //                     icon: const Icon(Icons.refresh, color: AppColors.black),
      //                     label: Text(
      //                       'Reset',
      //                       style: AppTextStyles.body(context,
      //                           color: AppColors.black, fontWeight: FontWeight.bold),
      //                     ),
      //                   ),
      //                 ),
      //               ],
      //             ),
      //           ],
      //         ),
      //       ),
      //     ),
      //   ),
      // ),
      drawer: FilterDrawer(
        // selectedState: loginController.selectedPlace,
        // selectedDistrict: loginController.selectedDistrict,
        // selectedArea: loginController.selectedArea,
        //   selectedUserType:loginController.selectedUserType,
        // onStateChanged: (value) => setState(() => loginController.selectedPlace = value),
        // onDistrictChanged: (value) => setState(() => loginController.selectedDistrict = value),
        // onAreaChanged: (value) => setState(() => loginController.selectedArea = value),
        // onUserTypeChanged: (value) => setState(() => loginController.selectedUserType = value),
        onApply: () {
          loginController.selectedPlace;
          loginController.selectedDistrict;
          loginController.selectedArea;
          print(loginController.selectedPlace);
          print(loginController.selectedArea);
          print(loginController.selectedDistrict);
          Get.toNamed('/filterResultPage', arguments: {
            'selectedState': loginController.selectedPlace,
            'selectedDistrict': loginController.selectedDistrict,
            'selectedArea':loginController.selectedArea,
          });
          },
        onReset: () {
          setState(() {
            loginController.selectedPlace = null;
            loginController.selectedDistrict = null;
            loginController.selectedArea = null;
            loginController.selectedUserType=null;
          });
        },
      ),
body: GetBuilder<LoginController>(
    init: loginController,
    builder: (controller) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
        Container(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.15),
              spreadRadius: 2,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        height: 50,
        child: Row(
          children: [
            const Icon(Icons.search, color: Colors.grey, size: 24),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search dental clinic",
                  hintStyle: AppTextStyles.caption(context),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                ),
               // style: AppTextStyles.body(color: AppColors.primary),
                cursorColor: AppColors.primary,
              ),
            ),

            Card(
              elevation: 2,color: AppColors.white,
              child: Center(
                child: IconButton(
                  onPressed: () {
                    _scaffoldKey.currentState!.openDrawer();
                    },
                  icon:  Icon(Icons.filter_list, color: Colors.black, size: size*0.06),
                  splashRadius: 22,
                ),
              ),
            ),

          ],
        ),

        ),
            Text(
                "Top Dentist in your State",
                textAlign: TextAlign.center,
                style: AppTextStyles.caption(
                  context,color: AppColors.grey)
            ),
            SizedBox(height: size * 0.01),

            SizedBox(
              height: size * 0.76,
              child: ListView.builder(
                itemCount: doctors.length,
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                //physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  final doctor = doctors[index];
                  return Card(
                    color: AppColors.white,
                    margin: const EdgeInsets.all( 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonImageCard(
                            imageUrl: doctor.doctorImages,
                            isFavorite: doctor.isFavorite,
                            onFavoriteTap: () {
                              debugPrint("${doctor.name} Favorite clicked!");
                            },
                            onTap: () {
                              //showCustomToast(context,"Login Success");
                              debugPrint("${doctor.name} Card tapped");
                            },
                          ),
                          const SizedBox(height: 4),
                          Text(
                            doctor.name,
                            style: AppTextStyles.subtitle(context, color: AppColors.black),
                          ),
                          Row(
                            children: [
                              Text(
                                doctor.hospitalName,
                                style: const TextStyle(color: Colors.black, fontSize: 13),
                              ),
                              const Text(
                                ", ",
                                style: TextStyle(color: Colors.black, fontSize: 13),
                              ),
                              Text(
                                doctor.location,
                                style: const TextStyle(color: Colors.black, fontSize: 13),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: size * 0.01),
            Text(
                "Popular Dental Clinics",
                textAlign: TextAlign.center,
                style: AppTextStyles.caption(
                    context,color: AppColors.grey)
            ),
            SizedBox(height: size * 0.01),
      //   GetBuilder<LoginController>(
      //       init: loginController,
      //       builder: (controller){
      //       return ListView.builder(
      //         itemCount: loginController.profileList.length,
      //         scrollDirection: Axis.vertical,
      //         shrinkWrap: true,
      //         physics: const NeverScrollableScrollPhysics(),
      //         itemBuilder: (BuildContext context, int index) {
      //           final profile = loginController.profileList[index];
      //           print("${AppConstants.baseUrl}${profile.images[0]??""}");
      //           String firstImageUrl = profile.images.firstWhere(
      //                 (img) => img.toLowerCase().endsWith('.jpg') || img.toLowerCase().endsWith('.png'),
      //             orElse: () => '', // fallback if no image found
      //           );
      //
      //           String address = "";
      //
      //           if (profile.address.isNotEmpty) {
      //             List<String> parts = [];
      //
      //             if ((profile.address["state"] ?? "").isNotEmpty) {
      //               parts.add(profile.address["state"]);
      //             }
      //             if ((profile.address["district"] ?? "").isNotEmpty) {
      //               parts.add(profile.address["district"]);
      //             }
      //             if ((profile.address["city"] ?? "").isNotEmpty) {
      //               parts.add(profile.address["city"]);
      //             }
      //
      //             address = parts.join(", ");
      //           }
      //           return Padding(
      //               padding: const EdgeInsets.all(10.0),
      //               child: Container(
      //                 decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),color: AppColors.white,),
      //                 // shape: RoundedRectangleBorder(
      //                 //   borderRadius: BorderRadius.circular(12),
      //                 // ),
      //                 // elevation: 3,
      //                 child: Padding(
      //                   padding: const EdgeInsets.all(10.0),
      //                   child: Row(
      //                     children: [
      //                       ClipRRect(
      //                         borderRadius: BorderRadius.circular(5),
      //                         child: Image.network( firstImageUrl.isNotEmpty
      //                             ? '${AppConstants.baseUrl}$firstImageUrl':"",
      //                           width: size*0.3,
      //                           height:size*0.25,
      //                           fit: BoxFit.cover,
      //                           errorBuilder: (context, error, stackTrace) {
      //                             return Image.asset(
      //                               'assets/images/lp3.jpg',
      //                               width: size*0.3,
      //                               height:size*0.25,
      //                               fit: BoxFit.cover,
      //                             );
      //                           },
      //                         ),
      //                       ),
      //
      //                       Expanded(
      //                         child: Padding(
      //                           padding:   const EdgeInsets.all(8.0),
      //                           child: Column(
      //                             crossAxisAlignment: CrossAxisAlignment.start,
      //                             mainAxisAlignment: MainAxisAlignment.start,
      //                             children: [
      //                               Row(
      //                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //                                 children: [
      //                                   Text(
      //                                     (profile.userType=='Dental Clinic'||(profile.userType=='Dental Consultant'))? "Dr.${profile.name??" "}":profile.name??"",
      //                                     softWrap: true,
      //                                     style: AppTextStyles.body(
      //                                         context, color: AppColors.black,fontWeight:FontWeight.bold,),
      //                                     textAlign: TextAlign.start,
      //                                     maxLines: 2,
      //                                     overflow: TextOverflow.ellipsis,
      //                                   ),
      //                                   Text(
      //                                    "• ${ profile.isActive? "Active":"Inactive"}",
      //                                     softWrap: true,
      //                                     style: AppTextStyles.caption(
      //                                       context, color: profile.isActive?Colors.green:Colors.redAccent,fontWeight: FontWeight.w400),
      //                                   ),
      //                                 ],
      //                               ),
      //                               Text(
      //                                 // "Oral Surgery",
      //                                 "UserId: ${profile.userId??""}",
      //                                 softWrap: true,
      //                                 style: AppTextStyles.caption(
      //                                   context, color: AppColors.black,),
      //                               ),
      //                               Text(
      //                                 // "Oral Surgery",
      //                                 "UserType: ${profile.userType??""}",
      //                                 softWrap: true,
      //                                 style: AppTextStyles.caption(
      //                                   context, color: AppColors.black,),
      //                               ),
      //                               Text(
      //                                 // "Oral Surgery",
      //                                 "Address: $address",
      //                                 softWrap: true,
      //                                 style: AppTextStyles.caption(
      //                                   context, color: Colors.grey,),
      //                               ),
      //                               SizedBox(
      //                                 height: size*0.06,
      //                                 child: Row(
      //                                   children: [
      //                                     Center(child: IconButton(icon:Icon(Icons.call,size: size*0.04,color: AppColors.primary,),
      //                                       onPressed: (){
      //                                       _launch(profile.mobileNumber??"");
      //                                     },
      //                                     )),
      //
      //                                     Text(
      //                                       profile.mobileNumber??"",
      //                                       softWrap: true,
      //                                       style: AppTextStyles.caption(
      //                                         context, color: AppColors.black,),
      //                                     ),
      //                                   ],
      //                                 ),
      //                               ),
      //
      //                             ]),
      //                         ),
      //                       ),
      //                     ],
      //                   ))));});
      //   }
      // ),
          // Api.userInfo.read('userType')=="Dental Clinic" ?
            ListView.builder(
              itemCount: doctors.length,
              scrollDirection: Axis.vertical,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                final doctor = doctors[index]; // Get doctor object
                return Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Card(
                    color: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Get.toNamed('/clinicProfilePage');
                              },
                            child: Container(
                              width: double.infinity,
                              height: MediaQuery.of(context).size.height * 0.36,
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.15),
                                    blurRadius: 6,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Stack(
                                children: [
                                  // Background Image
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.network(
                                      doctor.imageUrl, // dynamic image
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: double.infinity,
                                      errorBuilder: (context, error, stackTrace) =>
                                          Image.asset(
                                            doctor.imageUrl,
                                            // "assets/images/doctor1.jpg",
                                            fit: BoxFit.cover,
                                            width: double.infinity,
                                            height: double.infinity,
                                          ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    left: 0,
                                    right: 0,
                                    child: Container(
                                      height: MediaQuery.of(context).size.height * 0.08,
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.4),
                                        borderRadius: const BorderRadius.only(
                                          bottomLeft: Radius.circular(10),
                                          bottomRight: Radius.circular(10),
                                        ),
                                      ),
                                      alignment: Alignment.center,
                                      child: Column(
                                        children: [
                                          Text(
                                            doctor.hospitalName,
                                            style: AppTextStyles.subtitle(context,
                                                color: AppColors.white),
                                            textAlign: TextAlign.center,
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 5.0, right: 5),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                   // "Oral Surgery",
                                                   doctor.specialisation??" ",
                                                    softWrap: true,
                                                    style: AppTextStyles.caption(
                                                        context, color: AppColors.white),
                                                    textAlign: TextAlign.start,
                                                    maxLines: 2,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                Text(
                                                  doctor.location, // dynamic location
                                                  style: AppTextStyles.caption(
                                                      context, color: AppColors.white),
                                                  textAlign: TextAlign.center,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            )
           // :Center(child: Text('No Data Found',style: AppTextStyles.caption(context,color: AppColors.black),))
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
