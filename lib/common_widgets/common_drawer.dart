// import 'package:flutter/material.dart';
// import 'package:locate_your_dentist/api/api.dart';
// import 'package:locate_your_dentist/common_widgets/common_textfield.dart';
// import '../common_widgets/common_textstyles.dart';
// import '../common_widgets/color_code.dart';
// import '../modules/auth/login_screen/login_controller.dart';
// import 'package:get/get.dart';
//
// class FilterDrawer extends StatelessWidget {
//   // final String? selectedState;
//   // final String? selectedDistrict;
//   // final String? selectedArea;
//   // final String? selectedUserType;
//
//   final Function(String?) onStateChanged;
//   final Function(String?) onDistrictChanged;
//   final Function(String?) onAreaChanged;
//   final Function(String?) onUserTypeChanged;
//
//   final VoidCallback onApply;
//   final VoidCallback onReset;
//
//    FilterDrawer({
//     super.key,
//     // required this.selectedState,
//     // required this.selectedDistrict,
//     // required this.selectedArea,
//     //  required this.selectedUserType,
//     required this.onStateChanged,
//     required this.onDistrictChanged,
//     required this.onAreaChanged,
//      required this.onUserTypeChanged,
//     required this.onApply,
//     required this.onReset,
//   });
//   final loginController=Get.put(LoginController());
//
//   @override
//   Widget build(BuildContext context) {
//     double size = MediaQuery.of(context).size.width;
//
//     return SizedBox(
//       width: size * 0.8,
//       child: Drawer(
//         shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.only(
//             topRight: Radius.circular(25),
//             bottomRight: Radius.circular(25),
//           ),
//         ),
//         child: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.white, Colors.grey.shade100],
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//             ),
//           ),
//           child: ListView(
//             padding: const EdgeInsets.all(16),
//             children: [
//               // HEADER
//               Container(
//                 padding: const EdgeInsets.symmetric(vertical: 20),
//                 decoration: BoxDecoration(
//                   color: AppColors.primary.withOpacity(0.9),
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 child: Center(
//                   child: Text(
//                     '🔍 Filters',
//                     style: AppTextStyles.body(context, color: Colors.white),
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: size*0.03),
//
//               Text(
//                 'Select State',
//                 style: AppTextStyles.body(context,
//                     fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: size*0.01),
//               CustomDropdownField(
//                 hint: "Choose State",
//                 icon: Icons.location_city,
//                 fillColor: Colors.grey[100],
//                 borderColor: AppColors.grey,
//                 items: const ["Chennai", "Bangalore", "Mumbai"],
//                 selectedValue: loginController.selectedState,
//                 onChanged: onStateChanged,
//               ),
//
//               SizedBox(height: size*0.01),
//               Text(
//                 'Select District',
//                 style: AppTextStyles.body(context,
//                     fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: size*0.01),
//               CustomDropdownField(
//                 hint: "Choose District",
//                 icon: Icons.map,
//                 fillColor: Colors.grey[100],
//                 borderColor: AppColors.grey,
//                 items: const ["Kanchipuram", "Thiruvalluvar", "Chengalpattu"],
//                 selectedValue: loginController.selectedDistrict,
//                 onChanged: onDistrictChanged,
//               ),
//
//               SizedBox(height: size*0.01),
//               Text(
//                 'Select Area',
//                 style: AppTextStyles.body(context,
//                     fontWeight: FontWeight.bold),
//               ),
//                SizedBox(height: size*0.01),
//               CustomDropdownField(
//                 hint: "Choose Area",
//                 icon: Icons.place_outlined,
//                 fillColor: Colors.grey[100],
//                 borderColor: AppColors.grey,
//                 items: const ["T Nagar", "Velachery", "Anna Nagar"],
//                 selectedValue: loginController.selectedArea,
//                 onChanged: onAreaChanged,
//               ),
//               SizedBox(height: size*0.01),
//               if(Api.userInfo.read('userType')=='admin'||Api.userInfo.read('userType')=='superAdmin')
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//               Text(
//                 'Select UserType',
//                 style: AppTextStyles.body(context,
//                     fontWeight: FontWeight.bold),
//               ),
//                   SizedBox(height: size*0.01),
//               CustomDropdownField(
//                 hint: "Choose UserType",
//                 icon: Icons.person,
//                 fillColor: Colors.grey[100],
//                 borderColor: AppColors.grey,
//                 items: const ["Dental Clinic", "Dental Lab", "Dental Shop","Dental Mechanic","Job Seekers","Dental Consultant"],
//                 selectedValue: loginController.selectedUserType,
//                 onChanged: onUserTypeChanged,
//               ),
//               ],),
//               const SizedBox(height: 30),
//
//               // BUTTONS
//               Row(
//                 children: [
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: AppColors.primary,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         padding: const EdgeInsets.symmetric(vertical: 12),
//                       ),
//                       onPressed: onApply,
//                       icon: const Icon(Icons.check_circle_outline,
//                           color: Colors.white),
//                       label: Text(
//                         'Apply',
//                         style: AppTextStyles.body(
//                           context,
//                           color: AppColors.white,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: ElevatedButton.icon(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.grey.shade300,
//                         foregroundColor: AppColors.black,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         padding: const EdgeInsets.symmetric(vertical: 12),
//                       ),
//                       onPressed: onReset,
//                       icon: const Icon(Icons.refresh, color: AppColors.black),
//                       label: Text(
//                         'Reset',
//                         style: AppTextStyles.body(
//                           context,
//                           color: AppColors.black,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:locate_your_dentist/api/api.dart';
import 'package:locate_your_dentist/common_widgets/common_textfield.dart';
import '../common_widgets/common_textstyles.dart';
import '../common_widgets/color_code.dart';
import '../modules/auth/login_screen/login_controller.dart';
import 'package:get/get.dart';

class FilterDrawer extends StatelessWidget {
  final VoidCallback onApply;
  final VoidCallback onReset;
  FilterDrawer({
    super.key,
    required this.onApply,
    required this.onReset,
  });
  final loginController = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    double size = MediaQuery.of(context).size.width;
    return GetBuilder<LoginController>(
        builder: (controller){
        return SafeArea(
          child: SizedBox(
            width: size * 0.75,
            child: Drawer(
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.white, Colors.grey.shade100],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    // HEADER
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Text(
                          '🔍 Filters',
                          style: AppTextStyles.body(context, color: Colors.white),
                        ),
                      ),
                    ),
          
                    SizedBox(height: size * 0.03),
          
                    if (Api.userInfo.read('userType') != 'admin')
                      Text(
                      'Select State',
                      style: AppTextStyles.body(context, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: size * 0.01),
                    if (Api.userInfo.read('userType') != 'admin')
          
                        CustomDropdownField(
                      hint: "Choose State",
                      //icon: Icons.location_city,
                      fillColor: Colors.grey[100],
                      borderColor: AppColors.grey,
                      items: const ["Chennai", "Bangalore", "Mumbai"],
                      selectedValue: loginController.selectedState,
                      onChanged: (value) {
                        loginController.selectedState = value;
                        loginController.update();
                      }
                    ),
          
                    SizedBox(height: size * 0.01),
          
                    // DISTRICT
                    Text(
                      'Select District',
                      style: AppTextStyles.body(context, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: size * 0.01),
                     CustomDropdownField(
                      hint: "Choose District",
                     // icon: Icons.map,
                      fillColor: Colors.grey[100],
                      borderColor: AppColors.grey,
                      items: const ["Kanchipuram", "Thiruvalluvar", "Chengalpattu"],
                      selectedValue: loginController.selectedDistrict,
                      onChanged: (value) {
                        loginController.selectedDistrict = value;
                        loginController.update();
                      }
                    ),
          
                    SizedBox(height: size * 0.01),
          
                    // AREA
                    Text(
                      'Select Area',
                      style: AppTextStyles.body(context, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: size * 0.01),
                    CustomDropdownField(
                      hint: "Choose Area",
                     // icon: Icons.place_outlined,
                      fillColor: Colors.grey[100],
                      borderColor: AppColors.grey,
                      items: const ["T Nagar", "Velachery", "Anna Nagar"],
                      selectedValue: loginController.selectedArea,
                      onChanged: (value) {
                        loginController.selectedArea = value;
                        loginController.update();
                      }
                    ),
          
                    SizedBox(height: size * 0.01),
          
                    // if (Api.userInfo.read('userType') == 'admin' ||
                    //     Api.userInfo.read('userType') == 'superAdmin')
                    //   Column(
                    //     crossAxisAlignment: CrossAxisAlignment.start,
                    //     children: [
                    //       Text(
                    //         'Select UserType',
                    //         style: AppTextStyles.body(context, fontWeight: FontWeight.bold),
                    //       ),
                    //       SizedBox(height: size * 0.01),
                    //        CustomDropdownField(
                    //         hint: "Choose UserType",
                    //         icon: Icons.person,
                    //         fillColor: Colors.grey[100],
                    //         borderColor: AppColors.grey,
                    //         items: const [
                    //           "Dental Clinic",
                    //           "Dental Lab",
                    //           "Dental Shop",
                    //           "Dental Mechanic",
                    //           "Job Seekers",
                    //           "Dental Consultant"
                    //         ],
                    //         selectedValue: loginController.selectedUserType,
                    //         onChanged: (value) => loginController.selectedUserType = value,
                    //       ),
                    //     ],
                    //   ), // if (Api.userInfo.read('userType') == 'admin' ||
                    //     Api.userInfo.read('userType') == 'superAdmin')
                    //   Column(
                    //     crossAxisAlignment: CrossAxisAlignment.start,
                    //     children: [
                    //       Text(
                    //         'Select UserType',
                    //         style: AppTextStyles.body(context, fontWeight: FontWeight.bold),
                    //       ),
                    //       SizedBox(height: size * 0.01),
                    //        CustomDropdownField(
                    //         hint: "Choose UserType",
                    //         icon: Icons.person,
                    //         fillColor: Colors.grey[100],
                    //         borderColor: AppColors.grey,
                    //         items: const [
                    //           "Dental Clinic",
                    //           "Dental Lab",
                    //           "Dental Shop",
                    //           "Dental Mechanic",
                    //           "Job Seekers",
                    //           "Dental Consultant"
                    //         ],
                    //         selectedValue: loginController.selectedUserType,
                    //         onChanged: (value) => loginController.selectedUserType = value,
                    //       ),
                    //     ],
                    //   ),
          
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            onPressed: onApply,
                            icon: const Icon(Icons.check_circle_outline, color: Colors.white),
                            label: Text(
                              'Apply',
                              style: AppTextStyles.body(
                                context,
                                color: AppColors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey.shade300,
                              foregroundColor: AppColors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            onPressed: onReset,
                            icon: const Icon(Icons.refresh, color: AppColors.black),
                            label: Text(
                              'Reset',
                              style: AppTextStyles.body(
                                context,
                                color: AppColors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }
}
