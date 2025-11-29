import 'package:flutter/material.dart';
import 'package:locate_your_dentist/api/api.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_bottom_navigation.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';
import 'package:locate_your_dentist/modules/profiles/jobseeker_edit_profile.dart';
import 'package:locate_your_dentist/modules/profiles/pdf_path_view_page.dart';
import 'package:get/get.dart';
import 'package:locate_your_dentist/utills/constants.dart';

class JobSeekerProfilePage extends StatefulWidget {
  const JobSeekerProfilePage({super.key});

  @override
  State<JobSeekerProfilePage> createState() => _JobSeekerProfilePageState();
}

class _JobSeekerProfilePageState extends State<JobSeekerProfilePage> {
  final loginController=Get.put(LoginController());
  final String name = "Saswanth Kumar";
  final String email = "saswanth@gmail.com";
  final String phone = "+91 9876543210";
  final String marital = "Single";
  final String dob = "12 Aug 2001";
  final String profileImage = "https://fastly.picsum.photos/id/64/200/300.jpg?hmac=test";

  final String state = "Tamil Nadu";
  final String district = "Chengalpattu";
  final String city = "Tambaram";

  final String college = "SRM Dental College";
  final String degree = "B.D.S";
  final String percentage = "85%";
  final String experience = "3 Years - Senior Dental Assistant";
  final String companyDetails =
      "Worked at Bright Smile Dental Clinic for 3 years.\n"
      "Handled patient care, assisted surgeons, managed tools, and ensured sterilization.";
  final String about =
      "Passionate dental assistant focused on patient care, clinical assistance, "
      "equipment handling, and smooth operation of dental procedures.";
  final String resumeUrl = "https://www.africau.edu/images/default/sample.pdf";
  @override
  // void initState() {
  //   super.initState();
  //   loginController.getProfileByUserId(Api.userInfo.read('selectUserId'), context);
  // }
  Widget build(BuildContext context) {
    double size = MediaQuery.of(context).size.width;
    final address = loginController.userData.first.address ?? {};
    final collegeDetails = loginController.userData.first.details['collegeDetails'] ?? {};
    final ug = collegeDetails['ugDegree'] ?? {};
    final pg = collegeDetails['pgDegree'] ?? {};
    final experiences = loginController.userData.first.details['experienceDetails'] ?? [];
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if(loginController.userData.isEmpty)
              Center(child: Text('No data found',style: AppTextStyles.caption(context),),),
            // if(loginController.isLoading)
            //   const Center(child: CircularProgressIndicator(color: AppColors.primary,)),
            if(loginController.userData.isNotEmpty)

           Stack(
              children: [
                SafeArea(
                  child: Container(
                    height: size * 0.55,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.primary, AppColors.secondary],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(45),
                        bottomRight: Radius.circular(45),
                      ),
                    ),

                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // BACK BUTTON
                              GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: Icon(Icons.arrow_back,
                                    color: Colors.white, size: size * 0.08),
                              ),
                              // Text(
                              //   "Profile",
                              //   style: TextStyle(
                              //     fontSize: size * 0.06,
                              //     fontWeight: FontWeight.bold,
                              //     color: Colors.white,
                              //   ),
                              // ),

                              Icon(Icons.settings,
                                  color: Colors.white, size: size * 0.08),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),

                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: size * 0.15,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: size * 0.14,
                          backgroundImage: NetworkImage(AppConstants.baseUrl + loginController.userData.first.images[0]??""),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "${loginController.userData.first.name.toString()??""}",
                        style: TextStyle(
                            fontSize: size * 0.065,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),
    Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
              Text('About',textAlign:TextAlign.start, style: AppTextStyles.body(context,fontWeight: FontWeight.bold),),
        const SizedBox(height: 10),
        Text('${loginController.userData.first.details["description"].toString()??""} ',style: AppTextStyles.caption(context,fontWeight: FontWeight.normal),),
              Padding(
                padding: const EdgeInsets.only(right: 20),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    child:Text(
                    "Edit Profile",
                    style: TextStyle(
                        fontSize: size * 0.035,
                        decoration: TextDecoration.underline,
                        color: Colors.blueAccent),
                  ),onPressed: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) =>  EditProfilePage(),
                      ),
                    );
                  },
                ),)
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Row(
                  children: [
                    Text(
                      'Resume',
                      style: TextStyle(
                          fontSize: size * 0.045,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                    const SizedBox(height: 10),
                    IconButton(onPressed: (){

                    }, icon: Icon(Icons.edit,size: size*0.036,color: Colors.grey,))
                  ],
                ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: GestureDetector(
                        onTap: (){
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ViewPDFPage(pdfUrl: AppConstants.baseUrl + loginController.userData.first.certificates[0]??""),
                              ),
                            );

                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Icon(Icons.file_open,
                                color: AppColors.primary, size: size * 0.07),
                            Text(
                              loginController.userData.first.certificates[0].isNotEmpty?"Resume.pdf":"Upload PDF",
                             // AppConstants.baseUrl + loginController.userData.first.certificates[0]??"",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: size * 0.03,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                _sectionTitle("Contact Information", size),
                _contactTile(Icons.email_rounded, "Email",loginController.userData.first.email.toString()??"", size),
                _contactTile(Icons.call, "Mobile", loginController.userData.first.mobileNumber.toString()??"", size),
                _contactTile(Icons.favorite, "Marital Status", loginController.userData.first.name.toString()??"", size),
                _contactTile(Icons.cake, "Date of Birth", loginController.userData.first.dob.toString()??"", size),
                _contactTile(Icons.location_on, "Location", "${loginController.userData.first.address["city"].toString()??""}, ${loginController.userData.first.address["district"].toString()??""}, ${loginController.userData.first.address["state"].toString()??""}", size),

                const SizedBox(height: 20),
                    // _sectionTitle("Academic Details", size),
                // _contactTile(Icons.school, "College", college, size),
                // _contactTile(Icons.workspace_premium, "Degree", degree, size),
                // _contactTile(Icons.assessment, "Percentage", percentage, size),
                    _sectionTitle("Academic Details", size),

                    if (ug.isNotEmpty)
                    _infoPanel(
                        icon: Icons.school,
                        title: "UG Details",
                        desc: "College:${ug['name'] ?? ""}\nDegree:${ug['degree'] ?? ""} -\nPercentage:${ug['percentage'] ?? ""}",
                        size: size),


                    if (pg.isNotEmpty)
                      _infoPanel(
                          icon: Icons.school,
                          title: "PG Details",
                          desc: "College: ${pg['name'] ?? ""}\n"
                              "Degree: ${pg['degree'] ?? ""}\n"
                              "Percentage: ${pg['percentage'] ?? ""}",
                          size: size),


                    const SizedBox(height: 20),

                    _sectionTitle("Experience", size),

                    if (experiences.isNotEmpty)
                      Column(
                        children: experiences.map<Widget>((exp) {
                          return _infoPanel(
                            icon: Icons.work_outline_rounded,
                            title: "${exp['companyName'] ?? ""}",
                            desc: "Duration: ${exp['experience'] ?? ""} \nDescription: ${exp['jobDescription'] ?? ""}",
                            size: size,
                          );
                        }).toList(),
                      )
                    else
                      Text("No experience available", style: TextStyle(fontSize: size*0.038, color: Colors.grey[700])),




                // _infoPanel(
                //     icon: Icons.person_outline,
                //     title: "About Me",
                //     desc: about,
                //     size: size),

                const SizedBox(height: 30),
      ]),
              ),
      ]),
    )
          ],
        ),
      ),
      bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),
    );
  }

  Widget _sectionTitle(String title, double size) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: TextStyle(
              fontSize: size * 0.04,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,),
        ),
      ),
    );
  }

  Widget _contactTile(IconData icon, String label, String value, double size) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: size * 0.055, color: Colors.grey),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                        fontSize: size * 0.04,
                        color: Colors.black87,
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text(value,
                    style: TextStyle(
                        fontSize: size * 0.038, color: Colors.grey[700])),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoPanel({
    required IconData icon,
    required String title,
    required String desc,
    required double size,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white.withOpacity(0.9),
      ),
      child: Row(
        children: [
          Icon(icon, size: size * 0.085, color: Colors.black54),
          const SizedBox(width: 15),
          Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                          fontSize: size * 0.04,
                          fontWeight: FontWeight.bold,
                          color: Colors.black)),
                  const SizedBox(height: 6),
                  Text(desc,
                      style: TextStyle(
                          fontSize: size * 0.038,
                          height: 1.4,
                          color: Colors.grey[800])),
                ],
              )),
        ],
      ),
    );
  }
}
