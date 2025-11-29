import 'package:flutter/material.dart';
import 'package:locate_your_dentist/api/api.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_bottom_navigation.dart';
import 'package:locate_your_dentist/common_widgets/common_drawer.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:locate_your_dentist/common_widgets/platform_helper.dart';
import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';
import 'package:get/get.dart';
import 'package:locate_your_dentist/modules/dashboard/superAdmin.dart';
import '../../common_widgets/common_widget_all.dart';
import '../../model/profile_model.dart';

class userTypeList extends StatefulWidget {
  const userTypeList({super.key});

  @override
  State<userTypeList> createState() => _userTypeListState();
}

class _userTypeListState extends State<userTypeList> {
  final loginController = Get.put(LoginController());
  final GlobalKey<ScaffoldState> _scaffoldKeyUser = GlobalKey<ScaffoldState>();
  List<ProfileModel> filteredProfiles = [];
  final TextEditingController searchController = TextEditingController();
 String?userType;
  List<ProfileModel> getFilteredProfiles() {
    if (userType == null || userType!.isEmpty) {
      return loginController.profileList;
    }
    return loginController.profileList
        .where((p) => p.userType.toLowerCase() == userType!.toLowerCase())
        .toList();
  }
  @override
  void iniState(){
    super.initState();
    getFilteredProfiles();
  }
  Widget build(BuildContext context) {
    double size = MediaQuery.of(context).size.width;
    print("Filtered profiles length: ${filteredProfiles.length}");
    return WillPopScope(
      onWillPop: () async {
        Get.toNamed('/${pageUserType(Api.userInfo.read('userType') ?? "")}');
        return true;
      },
      child: Scaffold(
        key: _scaffoldKeyUser,
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          elevation: 0,
          centerTitle: true,
          title: Text('${userType??""} Lists',
              style: AppTextStyles.subtitle(context, color: AppColors.white)),
          automaticallyImplyLeading: true,
          iconTheme: const IconThemeData(color: AppColors.white),
        ),
        backgroundColor: AppColors.backGroundColor,
        drawer: FilterDrawer(
          onApply: () async{
            print("Selected State: ${loginController.selectedState}");
            print("Selected District: ${loginController.selectedDistrict}");
            print("Selected Area: ${loginController.selectedArea}");
            print("Selected UserType: ${userType}");
            Get.toNamed(
              '/filterResultPage',
              // arguments: {
              //   "userType": userType,
              //   "state": loginController.selectedState,
              //   "district": loginController.selectedDistrict,
              //   "city": loginController.selectedArea,
              // },
            );
            await loginController.getProfileDetails(
              userType,
              loginController.selectedState,
              loginController.selectedDistrict,
              loginController.selectedArea,'',
              context,
            );
          },
          onReset: () {
            setState(() {
              loginController.selectedPlace = null;
              loginController.selectedDistrict = null;
              loginController.selectedArea = null;
              loginController.selectedUserType=null;
              loginController.selectedState=null;
            });
          },
        ),
        body: GetBuilder<LoginController>(
          builder: (controller) {
            final filteredProfiles = (userType == null || userType!.isEmpty)
                ? controller.profileList
                : controller.profileList
                .where((p) => p.userType.toLowerCase() == userType!.toLowerCase())
                .toList();

            print("Filtered profiles length: ${filteredProfiles.length}");
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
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
                              controller: searchController,
                              decoration: InputDecoration(
                                hintText: "Search dental clinic",
                                hintStyle: AppTextStyles.caption(context,fontWeight: FontWeight.normal,color: AppColors.grey),
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: const EdgeInsets.symmetric(vertical: 8),
                              ),
                              style: AppTextStyles.caption(context,color: AppColors.black),
                              cursorColor: AppColors.primary,
                              onChanged: (value) {
                                print("Search text: $value");
                                loginController.getProfileDetails(userType, '', '', '', value,context);
                              },
                            ),
                          ),

                          Card(
                            elevation: 2,color: AppColors.white,
                            child: Center(
                              child: IconButton(
                                onPressed: () {
                                  _scaffoldKeyUser.currentState!.openDrawer();
                                },
                                icon:  Icon(Icons.filter_list, color: Colors.black, size: size*0.06),
                                splashRadius: 22,
                              ),
                            ),
                          ),

                        ],
                      ),

                    ),

                    if (filteredProfiles.isEmpty)
                      Center(
                          child: Text('No data found',
                              style: AppTextStyles.caption(context))),
                    if (filteredProfiles.isNotEmpty)
                      Column(
                        children: filteredProfiles
                            .map((profile) => GestureDetector(
                          onTap: () {
                            print('userlistId ${profile.userId}');
                            Api.userInfo
                                .write('selectUserId', profile.userId ?? '');
                            if (PlatformHelper.platform != "Web") {
                              loginController.getProfileByUserId( profile.userId ?? '', context);
                              Get.toNamed('/${profilePage(profile.userType)}');
                            }
                          },
                          child: SuperAdminProfileCard(
                            profile: profile,
                            size: MediaQuery.of(context).size.width,
                            onCall: () {
                              launchCall(profile.mobileNumber);
                            },
                          ),
                        ))
                            .toList(),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
        bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),
      ),
    );
  }
}