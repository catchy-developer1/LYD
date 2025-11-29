import 'package:flutter/material.dart';
import 'package:locate_your_dentist/api/api.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_bottom_navigation.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';
import 'package:get/get.dart';
import 'package:locate_your_dentist/utills/constants.dart';

class FilterResultPage extends StatefulWidget {
  const FilterResultPage({super.key});
  @override
  State<FilterResultPage> createState() => _FilterResultPageState();
}
class _FilterResultPageState extends State<FilterResultPage> {
  List<Map<String,dynamic>> filterResult=[
    {"name":"Catchy Technical Lab",    "description":   "Catchy International offers the best in health care to patients who have come to trust the hospital as one of India’s best.  A 1000-bed facility offering superlative treatment in 63 specialities, MIOT proudly lays claim to a team of world-class professionals who use our state-of-the-art infrastructure and cutting-edge technology to heal and give hope to our patients. Consistently adjudged as a leader in healthcare, Catchy International attracts patients from 130 countries who seek our expertise in moving towards wellness",
    "Address":"Kattupakkam ,Chennai","image":"assets/images/Dental_Lab02.jpg"},
    {"name":"Zion Technical Lab",    "description":   "Zion offers the best in health care to patients who have come to trust the hospital as one of India’s best.  A 1000-bed facility offering superlative treatment in 63 specialities, MIOT proudly lays claim to a team of world-class professionals who use our state-of-the-art infrastructure and cutting-edge technology to heal and give hope to our patients. Consistently adjudged as a leader in healthcare, Catchy International attracts patients from 130 countries who seek our expertise in moving towards wellness",
      "Address":"Mylapore ,Chennai","image":"assets/images/Dental_Lab02.jpg"}
  ];
  final loginController=Get.put(LoginController());
  final args = Get.arguments as Map<String, dynamic>?;
  @override
  @override
  void initState() {
    super.initState();
    //_loadData();
  }

  void _loadData() async {
    final args = Get.arguments as Map<String, dynamic>?;

    String? userType = args?['userType'];
    String? selectedState = args?['state'];
    String? selectedDistrict = args?['district'];
    String? selectedArea = args?['city'];
    String? searchText=args?["searchText"];
    print("userType: $userType");
    print("state: $selectedState");
    print("district: $selectedDistrict");
    print("area: $selectedArea");

    await loginController.getProfileDetails(
      userType,
      selectedState,
      selectedDistrict,
      selectedArea,searchText,
      context,
    );}
  @override
  Widget build(BuildContext context) {
    double size = MediaQuery.of(context).size.width;
    String? selectedUserType = args?['selecteduserType'];
    print('userlist$selectedUserType');
    return WillPopScope(
      onWillPop: () async {
        loginController.getProfileDetails(
          Api.userInfo.read('selectedUserType'),
          loginController.selectedState,
          loginController.selectedDistrict,
          loginController.selectedArea,'',
          context,
        );
        // Get.toNamed('/userTypeListPage', arguments: {
        //   'userType': selectedUserType,
        // });
         return true;
      },
      child: Scaffold(
        backgroundColor: Colors.grey[300],
        appBar: AppBar(title: Text('Filter Result',style: AppTextStyles.headline(context,color: AppColors.white),),
        backgroundColor: AppColors.primary,iconTheme: const IconThemeData(color: AppColors.white),
        ),
        body: GetBuilder<LoginController>(
            init: loginController,
            builder: (controller) {
            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ListView.builder(
                        itemCount:controller.profileList.length ,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context,index){
                          final profile=controller.profileList[index];
                          String firstImage = profile.images.firstWhere(
                                (img) =>
                            img.toLowerCase().endsWith('.jpg') ||
                                img.toLowerCase().endsWith('.png'),
                            orElse: () => "",
                          );
                          List<String> parts = [];
                          if ((profile.address["state"] ?? "").isNotEmpty) parts.add(profile.address["state"]);
                          if ((profile.address["district"] ?? "").isNotEmpty) parts.add(profile.address["district"]);
                          if ((profile.address["city"] ?? "").isNotEmpty) parts.add(profile.address["city"]);
                          String address = parts.join(", ");
                        return Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Container(
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),color: AppColors.white),
                            child:Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                 ClipRRect(
                                    borderRadius:BorderRadius.circular(10),
                                     child: Image.network(firstImage.isNotEmpty
                                         ? "${AppConstants.baseUrl}$firstImage"
                                         : "",
                                       width: double.infinity,
                                       height: size * 0.6,
                                       fit: BoxFit.cover,
                                       errorBuilder: (c, e, s) => Image.asset(
                                         'assets/images/lp3.jpg',
                                         width: double.infinity,
                                         height: size * 0.6,
                                         fit: BoxFit.cover,
                                       ),                                   ),
                                 ),
                            Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    //const SizedBox(height: 10,),
                                    Text(address,style: AppTextStyles.caption(context,color: AppColors.grey),),
                                    const SizedBox(height: 5,),
                                    Text(profile.name,style: AppTextStyles.subtitle(context,color: AppColors.black),),
                                    const SizedBox(height: 10,),
                                    Text("Zion offers the best in health care to patients who have come to trust the hospital as one of India’s best.  A 1000-bed facility offering superlative treatment in 63 specialities, MIOT proudly lays claim to a team of world-class professionals",maxLines: 3,style: AppTextStyles.caption(context,color: AppColors.black,fontWeight: FontWeight.normal),),
                              ]),
                            )
                                ])
                          ),
                        );
                    })
                  ],
                ),
              ),
            );
          }
        ),
        bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),
      ),
    );
  }
}
