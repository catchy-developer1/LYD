import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:locate_your_dentist/common_widgets/common_bottom_navigation.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:locate_your_dentist/common_widgets/platform_helper.dart';
import 'package:locate_your_dentist/model/profile_model.dart';
import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';
import 'package:locate_your_dentist/utills/constants.dart';
import '../../api/api.dart';
import '../../common_widgets/color_code.dart';
import '../../common_widgets/common_widget_all.dart';

class SuperAdminDashboardPage extends StatefulWidget {
  const SuperAdminDashboardPage({super.key});
  @override
  State<SuperAdminDashboardPage> createState() =>
      _SuperAdminDashboardPageState();
}
class _SuperAdminDashboardPageState extends State<SuperAdminDashboardPage> {
  final LoginController loginController = Get.put(LoginController());
  @override
  void initState() {
    super.initState();
   Api.userInfo.read('userType')=="superAdmin"?
   loginController.getProfileDetails('', '', '', '', '',context): loginController.getProfileDetails('', Api.userInfo.read('state')??"", '', '', '',context);
  }
  @override
  Widget build(BuildContext context) {
    double size = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xFFEEEEEE),
      appBar: AppBar(
        title: Text(
          'Welcome',
          style: AppTextStyles.headline(context),
        ),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: Icon(
              Icons.notifications_none,
              color: AppColors.black,
              size: size * 0.08,
            ),
            onPressed: () {
              Get.toNamed('/notificationPage');
            },
          )
        ],
      ),
      drawer: SizedBox(
        width: size * 0.75,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Drawer(
            shape:  const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: Container(
              height: size*0.01,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: ListView(
                padding:  const EdgeInsets.all(5.0),
                children: [
                  Center(child: Text('LYC',style: AppTextStyles.subtitle(context,color: AppColors.white,),)),
                 CircleAvatar(
                  radius: size*0.07,backgroundColor: AppColors.white,
                  child: CircleAvatar(radius: size*0.065,child: Icon(Icons.local_hospital,color: AppColors.primary,size: size*0.06),),
                  ),
                  SizedBox(height: size*0.03,),
                  const Padding(
                    padding: EdgeInsets.all(5.0),
                    child: Divider(color: AppColors.white,thickness: 0.5,),
                  ),
                  // drawerTitle('Profile','assets/images/lp3.jpg','',context),
                  // SizedBox(height: size*0.005,),
                  drawerTitle('Admin','assets/images/lp3.jpg','',context),
                  SizedBox(height: size*0.005,),
                  drawerTitle('Dental Clinic','assets/images/lp3.jpg','',context),
                  SizedBox(height: size*0.005,),
                  drawerTitle('Dental Consultant','assets/images/lp3.jpg','',context),
                  SizedBox(height: size*0.005,),
                  drawerTitle('Dental Lab','assets/images/lp3.jpg','',context),
                  SizedBox(height: size*0.005,),
                  drawerTitle('Dental Mechanic','assets/images/lp3.jpg','',context),
                  SizedBox(height: size*0.005,),
                  drawerTitle('Dental Shop','assets/images/lp3.jpg','',context),
                  SizedBox(height: size*0.005,),
                  drawerTitle('Job Seekers','assets/images/lp3.jpg','',context),
                  SizedBox(height: size*0.005,),
                  drawerTitle('Settings','assets/images/lp3.jpg','',context),
                  SizedBox(height: size*0.005,),
                  drawerTitle('LogOut','assets/images/lp3.jpg','',context),

                ]
              )
            )
          )
        )
      ),
      body: GetBuilder<LoginController>(
        builder: (controller) {
          // if (controller.profileList.isEmpty) {
          //   return const Center(child: CircularProgressIndicator());
          // }
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                children: [
                  if(loginController.profileList.isEmpty)
                    Center(child: Text('No data found',style: AppTextStyles.caption(context),),),
                  if(loginController.isLoading)
                    const Center(child: CircularProgressIndicator(color: AppColors.primary,)),
                  if(loginController.profileList.isNotEmpty)
                  Column(
                    children: [
                      AdminDashboardWidget(profiles: controller.profileList),
                      const SizedBox(height: 15),
                      Text(
                        'Latest Users List',textAlign: TextAlign.start,
                         style: AppTextStyles.body(context,fontWeight: FontWeight.bold),
                            ),
                      Column(
                        children: controller.profileList.map((profile) {
                          return GestureDetector(
                            onTap: (){
                              print('userlistId${profile.userId}');
                              Api.userInfo.write('selectUserId',profile.userId??'');
                            PlatformHelper.platform!="Web" ?  Get.toNamed('/${profilePage(profile.userType)}') :"";
                            },
                            child: SuperAdminProfileCard(
                              profile: profile,
                              size: size,
                              onCall: () {
                                launchCall(profile.mobileNumber);
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),
    );
  }

}



class SuperAdminProfileCard extends StatelessWidget {
  final ProfileModel profile;
  final double size;
  final void Function()? onCall;

  const SuperAdminProfileCard({
    super.key,
    required this.profile,
    required this.size,
    this.onCall,
  });
  @override
  Widget build(BuildContext context) {
    String firstImage = profile.images.firstWhere((img) =>
      img.toLowerCase().endsWith('.jpg') || img.toLowerCase().endsWith('.png'), orElse: () => "",);
    List<String> parts = [];
    if ((profile.address["state"] ?? "").isNotEmpty) parts.add(profile.address["state"]);
    if ((profile.address["district"] ?? "").isNotEmpty) parts.add(profile.address["district"]);
    if ((profile.address["city"] ?? "").isNotEmpty) parts.add(profile.address["city"]);
    String address = parts.join(", ");
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: AppColors.white,
          boxShadow: const [
            BoxShadow(
                color: Colors.black12, blurRadius: 5, offset: Offset(0, 4))
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                firstImage.isNotEmpty
                    ? "${AppConstants.baseUrl}$firstImage"
                    : "",
                width: size * 0.28,
                height: size * 0.28,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Image.asset(
                  'assets/images/lp3.jpg',
                  width: size * 0.28,
                  height: size * 0.28,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        (profile.userType == "Dental Clinic" ||
                            profile.userType == "Dental Consultant")
                            ? "Dr. ${profile.name}"
                            : profile.name,
                        style: AppTextStyles.body(
                          context,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(color:profile.isActive
                            ? Colors.green
                            : Colors.redAccent,borderRadius: BorderRadius.circular(10) ),
                        child: Padding(
                          padding: const EdgeInsets.all(3.0),
                          child: Text(
                            "•${profile.isActive ? 'Active' : 'Inactive'}",
                            style: TextStyle(
                              color: AppColors.white,fontWeight: FontWeight.bold,fontSize: size*0.025),
                          ),
                        ),
                      )
                    ],
                  ),
                  Text("UserId: ${profile.userId}",
                      style: AppTextStyles.caption(context)),
                  Text("UserType: ${profile.userType}",
                      style: AppTextStyles.caption(context)),
                  Text("Address: $address",
                      style: AppTextStyles.caption(context,
                          color: Colors.grey)),
                  Row(children: [
                    IconButton(
                        icon: Icon(Icons.call,
                            size: size * 0.05, color: AppColors.primary),
                        onPressed: onCall),
                    Text(profile.mobileNumber,
                        style: AppTextStyles.caption(context)),
                  ])
                ],
              ),
            )
          ]),
        ),
      ),
    );
  }
}


class AdminDashboardWidget extends StatelessWidget {
  final List<ProfileModel> profiles;
  final loginController=Get.put(LoginController());
   AdminDashboardWidget({super.key, required this.profiles});
  @override
  Widget build(BuildContext context) {
    int total = profiles.length;
    int active = profiles.where((p) => p.isActive).length;
    int inactive = total - active;
    Map<String, int> typeCounts = {};
    for (var p in profiles) {
      typeCounts[p.userType] = (typeCounts[p.userType] ?? 0) + 1;
    }
    return Column(
      children: [
        _header(context),
        const SizedBox(height: 20),
        Row(
          children: [
            _statCard(
                context: context,
                title: "Total Users",
                value: "$total",
                icon: Icons.group,
                color: AppColors.primary),
            _statCard(
                context: context,
                title: "Active",
                value: "$active",
                icon: Icons.check_circle,
                color: Colors.green),
            _statCard(
                context: context,
                title: "Inactive",
                value: "$inactive",
                icon: Icons.cancel,
                color: Colors.red,),
          ],
        ),
        const SizedBox(height: 25),
        Column(
          children: typeCounts.entries
              .map((e) => _typeTile(e.key, e.value,context,
            onTap: () {
                Api.userInfo.write('selectedUserType', e.key);
                loginController.getProfileDetails(
                  Api.userInfo.read('selectedUserType'), '', '', '','', context,);
                Get.toNamed('/userTypeListPage');
              // Get.toNamed('/userTypeListPage', arguments: {
              //   'userType': e.key,
              // });
            },))
              .toList(),
        ),
      ],
    );
  }

  Widget _header(BuildContext context) {
    double size = MediaQuery.of(context).size.width;
    return Container(
      width: double.infinity,
      height: size*0.3,
      padding: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.secondary],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(18),
          bottomRight: Radius.circular(18),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Admin Dashboard",
              style: TextStyle(
                  fontSize: size * 0.065,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          Text("Overview of user activity",
              style: TextStyle(
                  fontSize: size * 0.035, color: Colors.white70)),
        ],
      ),
    );
  }

  Widget _statCard({
    required BuildContext context,
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    double size = MediaQuery.of(context).size.width;
    return Expanded(
      child: Container(
        height: size*0.3,
        margin: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 4))
            ]),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, size: size * 0.075, color: color),
                const Spacer(),
                Text(title,
                    style:
                    TextStyle(fontSize: size * 0.035, color: Colors.black54)),
                Text(value,
                    style:
                    TextStyle(fontSize: size * 0.05, color: color, fontWeight: FontWeight.bold)),
              ]),
        ),
      ),
    );
  }

  Widget _typeTile(String title, int count,context,{VoidCallback? onTap}) {
    double size = MediaQuery.of(context).size.width;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Card(
          color: AppColors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
             Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child:  Image.asset(
                      imgUserType(title),
                        width: size * 0.17,
                        height: size * 0.17,
                        fit: BoxFit.cover,
                      ),
                    ),),

                // CircleAvatar(
                //     backgroundColor: Colors.blue.withOpacity(0.15),
                //     child: const Icon(Icons.person, color: AppColors.primary)),
               Text(title,style: AppTextStyles.body(context,fontWeight: FontWeight.w500),),
                //SizedBox(width: size*0.02,),
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child:
                    CircleAvatar(
                      backgroundColor: AppColors.primary,
                      child: Text("$count", style:  TextStyle(color: Colors.white,fontSize: size*0.035,fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget drawerTitle(String title,String image,String page,context){
  double size=MediaQuery.of(context).size.width;
  return ListTile(
    leading: CircleAvatar(
      radius: size*0.055,backgroundColor: AppColors.white,
      child: CircleAvatar(radius: size*0.05,backgroundImage:  AssetImage(image),
      ),
    ),title: Text(title,style: AppTextStyles.caption(context,color: AppColors.white,fontWeight: FontWeight.bold),
  ),
    trailing: IconButton(onPressed: (){
      Get.toNamed('/$page');
    },
        icon:Icon(Icons.arrow_forward_ios,color: AppColors.white,size: size*0.03,)
    ),
  );
}