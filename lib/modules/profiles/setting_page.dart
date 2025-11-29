import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:locate_your_dentist/api/api.dart';
import '../../common_widgets/common_bottom_navigation.dart';
import '../../utills/app_color.dart';
import '../../common_widgets/common_textstyles.dart';
import '../../common_widgets/common_widget_all.dart';

class SettingsPage extends StatefulWidget {
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}
class _SettingsPageState extends State<SettingsPage> {
  late List<Map<String, dynamic>> settingList;

  String selectedUserType=Api.userInfo.read('userType')??"";
  @override
  void initState() {
    super.initState();
    String selectedUserType=Api.userInfo.read('userType')??"";
    print('type$selectedUserType');
   if (selectedUserType == 'Dental Lab') {
      setState(() {
      settingList = [
        {"title": "Lab Profile", "page": "/labProfilePage"},
        {"title": "Add Profile", "page": "/clinicEditProfile"},
        {"title": "Services", "page": "/viewServiceList"},
        {"title": "My Subscription", "page": "/viewPlanPage"},
        {"title": "About Us", "page": "/aboutUsPage"},
        {"title": "Help", "page": "/labContactForm"},
        {"title": "Privacy & Policy", "page": "/privacyPolicyPage"},
        {"title": "Terms & Conditions", "page": "/termsPage"},
        {"title": "Logout", "page": "/logout"},
      ];
      });
    } else if(selectedUserType=='superAdmin') {
      setState(() {
      settingList = [
        {"title": "Dashboard", "page": "/superAdminDashboard"},
        {"title": "Plans", "page": "/viewPlanPage"},
        {"title": "Edit Plans", "page": "/createPlanPage"},
        {"title": "admin", "page": "/userTypeListPage"},
        {"title": "Dental Clinic", "page": "/userTypeListPage"},
        {"title": "Dental Consultant", "page": "/userTypeListPage"},
        {"title": "Dental Lab", "page": "/userTypeListPage"},
        {"title": "Dental Shop", "page": "/userTypeListPage"},
        {"title": "Dental Mechanic", "page": "/userTypeListPage"},
        {"title": "Job Seekers", "page": "/userTypeListPage"},
        {"title": "About Us", "page": "/aboutUsPage"},
        {"title": "Help", "page": "/labContactForm"},
        {"title": "Privacy & Policy", "page": "/privacyPolicyPage"},
        {"title": "Terms & Conditions", "page": "/termsPage"},
        {"title": "Logout", "page": "/logout"},
      ];
      });
    }
    else if(selectedUserType=='admin') {
      setState(() {
        settingList = [
          {"title": "Dashboard", "page": "/superAdminDashboard"},
          {"title": "Plans", "page": "/viewPlanPage"},
          {"title": "Edit Plans", "page": "/createPlanPage"},
          {"title": "admin", "page": "/userTypeListPage"},
          {"title": "Dental Clinic", "page": "/userTypeListPage"},
          {"title": "Dental Consultant", "page": "/userTypeListPage"},
          {"title": "Dental Lab", "page": "/userTypeListPage"},
          {"title": "Dental Shop", "page": "/userTypeListPage"},
          {"title": "Dental Mechanic", "page": "/userTypeListPage"},
          {"title": "Job Seekers", "page": "/userTypeListPage"},
          {"title": "About Us", "page": "/aboutUsPage"},
          {"title": "Help", "page": "/labContactForm"},
          {"title": "Privacy & Policy", "page": "/privacyPolicyPage"},
          {"title": "Terms & Conditions", "page": "/termsPage"},
          {"title": "Logout", "page": "/logout"},
        ];
      });
    }
    else if(selectedUserType=='Dental Clinic') {
      setState(() {
        settingList = [
          {"title": "Clinic Profile", "page": "/clinicProfilePage"},
          {"title": "My Subscription", "page": "/viewPlanPage"},
          {"title": "Services", "page": "/viewServiceList"},
          {"title": "Add Profile", "page": "/clinicEditProfile"},
          {"title": "About Us", "page": "/aboutUsPage"},
          {"title": "Help", "page": "/labContactForm"},
          {"title": "Privacy & Policy", "page": "/privacyPolicyPage"},
          {"title": "Terms & Conditions", "page": "/termsPage"},
          {"title": "Logout", "page": "/logout"},
        ];
      });
    }
    else if(selectedUserType=='Dental Shop') {
      setState(() {
        settingList = [
          {"title": "Shop Profile", "page": "/labProfilePage"},
          {"title": "My Subscription", "page": "/viewPlanPage"},
          {"title": "Products", "page": "/viewServiceList"},
          {"title": "Add Profile", "page": "/clinicEditProfile"},
          {"title": "About Us", "page": "/aboutUsPage"},
          {"title": "Help", "page": "/labContactForm"},
          {"title": "Privacy & Policy", "page": "/privacyPolicyPage"},
          {"title": "Terms & Conditions", "page": "/termsPage"},
          {"title": "Logout", "page": "/logout"},
        ];
      });
    }
    else if(selectedUserType=='Dental Mechanic') {
      setState(() {
        settingList = [
          {"title": "Shop Profile", "page": "/labProfilePage"},
          {"title": "My Subscription", "page": "/viewPlanPage"},
          {"title": "Edit Profile", "page": "/clinicEditProfile"},
          {"title": "About Us", "page": "/aboutUsPage"},
          {"title": "Help", "page": "/labContactForm"},
          {"title": "Privacy & Policy", "page": "/privacyPolicyPage"},
          {"title": "Terms & Conditions", "page": "/termsPage"},
          {"title": "Logout", "page": "/logout"},
        ];
      });
    }
    else if(selectedUserType=='Dental Consultant') {
      setState(() {
        settingList = [
          {"title": "Profile", "page": "/labProfilePage"},
          {"title": "My Subscription", "page": "/viewPlanPage"},
          {"title": "Edit Profile", "page": "/clinicEditProfile"},
          {"title": "Services", "page": "/viewServiceList"},
          {"title": "About Us", "page": "/aboutUsPage"},
          {"title": "Help", "page": "/labContactForm"},
          {"title": "Privacy & Policy", "page": "/privacyPolicyPage"},
          {"title": "Terms & Conditions", "page": "/termsPage"},
          {"title": "Logout", "page": "/logout"},
        ];
      });
    }
    else if(selectedUserType=='Job Seekers') {
      setState(() {
        settingList = [
          {"title": "Profile", "page": "/jobSeekerViewProfilePage"},
          {"title": "My Subscription", "page": "/viewPlanPage"},
          {"title": "Edit Profile", "page": "/jobSeekerEditProfilePage"},
          {"title": "Jobs", "page": "/viewServiceList"},
           {"title": "About Us", "page": "/aboutUsPage"},
          // {"title": "Help", "page": "/labContactForm"},
          // {"title": "Privacy & Policy", "page": "/privacyPolicyPage"},
          // {"title": "Terms & Conditions", "page": "/termsPage"},
          {"title": "Logout", "page": "/logout"},
        ];
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    double s = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: AppColors.white,
        iconTheme: const IconThemeData(color: AppColors.black),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Settings',
                style: AppTextStyles.headline(context, color: AppColors.black),
              ),
              Text(
                'Please evaluate your options below',
                style: AppTextStyles.caption(context, color: AppColors.grey),
              ),
              SizedBox(height: s * 0.03),

              ...settingList.map((setting) {
                return Column(
                  children: [
                    CommonListTile(
                      title: setting['title'],
                      onTap: () => Get.toNamed(setting['page']),
                    ),
                    SizedBox(height: s * 0.03),
                  ],
                );
              }).toList(),

              // Text('follow us on',
              //     style: AppTextStyles.caption(context, color: AppColors.grey)),
              // SizedBox(height: s * 0.03),
              //
              // const Padding(
              //   padding: EdgeInsets.all(10.0),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.start,
              //     children: [
              //       CommonSettingContainer(images: "assets/images/facebook.png"),
              //       SizedBox(width: 10),
              //       CommonSettingContainer(images: "assets/images/instagram.png"),
              //       SizedBox(width: 10),
              //       CommonSettingContainer(images: "assets/images/youtube.png"),
              //       SizedBox(width: 10),
              //       CommonSettingContainer(images: "assets/images/linkein.png"),
              //     ],
              //   ),
              // ),

              // SizedBox(height: s * 0.01),
              // Text('App Version',
              //     style: AppTextStyles.subtitle(context, color: AppColors.black)),
              // SizedBox(height: s * 0.01),
              // Text('v0.0.1',
              //     style: AppTextStyles.caption(context, color: AppColors.grey)),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),
    );
  }
}
