import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/common_bottom_navigation.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import '../../common_widgets/blinks_texts.dart';
import '../../common_widgets/color_code.dart';
import 'package:get/get.dart';

class ViewPlan extends StatefulWidget {
  const ViewPlan({super.key});
  @override
  State<ViewPlan> createState() => _ViewPlanState();
}
class _ViewPlanState extends State<ViewPlan> {
  List<Map<String,dynamic>> planDetails=[];
  bool selectPlan=false;
  int? selectedIndex;
  String? userType;
  @override
  void initState() {
    super.initState();
    userType = 'Dental Clinic';
    viewPlan(userType!);
  }
  String currentPlan='Silver';
@override
  Widget build(BuildContext context) {
    double s=MediaQuery.of(context).size.width;
    final currentPlanDetails =
    planDetails.firstWhere((plan) => plan['planName'] == currentPlan);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: AppColors.white),
        title: Text('Choose Your Plan',style: AppTextStyles.headline(context,color: AppColors.white),),
        actions: [IconButton(onPressed: (){
          Get.toNamed('/createPlanPage');
        }, icon: Icon(Icons.edit,color: AppColors.white,size: s*0.06,))],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              //SizedBox(height: s*0.03,),
              Text(
                'Current Plan Details',
                style: AppTextStyles.subtitle(context, color: AppColors.primary),
              ),
              SizedBox(height: s*0.03,),

              Stack(
                clipBehavior: Clip.none,
                children: [
                  //if(selectPlan)
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [AppColors.primary, Colors.blueAccent],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Current Plan",
                                style: AppTextStyles.caption(context,
                                    color: Colors.white.withOpacity(0.9)),
                              ),
                               SizedBox(height: s*0.02),
                              Text(
                                currentPlanDetails['planName'],
                                style: AppTextStyles.subtitle(context, color: Colors.white),
                              ),
                              SizedBox(height: s*0.03),
                              Text(
                                "₹${currentPlanDetails['price']}",
                                style: AppTextStyles.headline(context, color: Colors.white),
                              ),
                              SizedBox(height: s*0.03),
                              ...List.generate(
                                (currentPlanDetails['features'] as List).length,
                                    (i) => Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Row(
                                    children: [
                                       Icon(Icons.check_circle, color: Colors.white, size: s*0.05),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          currentPlanDetails['features'][i],
                                          style: AppTextStyles.caption(context, color: Colors.white),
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
              SizedBox(height: s*0.03,),

              const BlinkingText(
                text: "Upgrade Your Plan",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text(
                    "Choose Your Plans",
                    style: AppTextStyles.caption(context,
                        color: Colors.grey),
                  ),
                ),
              ),
                 ListView.builder(
                     itemCount: planDetails.length,
                     shrinkWrap: true,
                     physics: const NeverScrollableScrollPhysics(),
                     itemBuilder: (BuildContext context,int index){
                       final plan=planDetails[index];
                        selectPlan = selectedIndex == index;
                       return Padding(
                         padding: const EdgeInsets.all(10.0),
                         child: GestureDetector(
                           onTap: (){
                             setState(() {
                               selectedIndex = index;
                             });},
                           child: Stack(
                             clipBehavior: Clip.none,
                             children: [
                               Padding(
                                 padding: const EdgeInsets.all(10.0),
                                 child: Card(
                                   elevation: 6, color:AppColors.white,
                                   child: Container(
                                     decoration: BoxDecoration(
                                       color: AppColors.white,
                                       borderRadius: BorderRadius.circular(10),
                                       border: Border.all(
                                         color:
                                         //AppColors.primary,
                                         selectPlan? AppColors.primary : AppColors.grey,
                                         width: 1.5,
                                       ),boxShadow: [
                                       BoxShadow(
                                         color: Colors.black.withOpacity(0.1),
                                         spreadRadius: 1,
                                         blurRadius: 6,
                                         offset: const Offset(0, 3)
                                       ),
                                     ],
                                     ),
                                     child: Padding(
                                       padding: const EdgeInsets.all(15.0),
                                       child: SingleChildScrollView(
                                         child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                           children: [
                                             Text(plan['planSlogo']??"",style: AppTextStyles.caption(context,color: AppColors.grey),),
                                             SizedBox(height: s*0.01,),
                                             SizedBox(
                                               height: s*0.17,
                                               child: Row(
                                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                 children: [
                                                   Column(
                                                     crossAxisAlignment: CrossAxisAlignment.start,
                                                     children: [
                                                       Text(plan['planName']??"",style: AppTextStyles.subtitle(context,color: AppColors.primary),),
                                                       Text("₹${plan['price']??"2000"}",style: AppTextStyles.body(context,color: AppColors.primary,fontWeight: FontWeight.bold),),
                                                     ],
                                                   ),
                                                  IconButton(onPressed: (){}, icon: Icon(Icons.bookmarks_rounded,size: s*0.06,color: AppColors.primary,))
                                                  // Image.asset('assets/images/plan.png',scale: 0.05,height: s*0.05,width: s*0.09,)
                                                 ],
                                               ),
                                             ),
                                             const Divider(color: AppColors.grey,thickness: 0.3,),
                                             SizedBox(height: s*0.01,),
                                             ...List.generate(
                                               (plan['features'] as List).length,
                                                   (i) => Padding(
                                                 padding: const EdgeInsets.only(bottom: 6),
                                                 child: Row(
                                                   children: [
                                                     Icon(Icons.check_circle, color: AppColors.primary, size: s*0.05),
                                                      SizedBox(width: s*0.01),
                                                     Expanded(
                                                       child: Text(
                                                         "${planDetails[index]['features'][i]}",
                                                         style: AppTextStyles.caption(
                                                           context,
                                                           color: AppColors.black,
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
                                   ),

                                 ),
                               ),
                               if(selectPlan)
                                 Positioned(top: -s*0.065,right: -s*0.01,child: CircleAvatar(radius: s*0.05,backgroundColor: Colors.green,child: Icon(Icons.check,color: AppColors.white,size: s*0.06,),),),

                               // Positioned(top: 5,right: 5,child: CircleAvatar(radius: s*0.05,backgroundColor: Colors.green,child: Icon(Icons.check,color: AppColors.white,size: s*0.06,),),)
                             ],
                           ),
                         ),
                       );
                     }),
              SizedBox(height: s*0.01,),

              SizedBox(
                height: s*0.12,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary,shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                    onPressed: (){}, child: Text('Upgrade Plan',style: AppTextStyles.body(context,color: AppColors.white),)),
              ),
              const SizedBox(height: 30,)
            ],
          ),
        ),
      ),
      bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),
    );
  }
  Future<void> viewPlan(String userType) async{
    if(userType=='Dental Clinic'){
      setState(() {
        planDetails = [
          {
            "planName": "Free",
            "planSlogo":"Great Place To Start",
            "price": "0",
            "features": [
              "Continue to Limited Access at no cost","List Your Dental Clinic Without images and Location Link"
            ]
          },
          {
            "planName": "Silver",
            "planSlogo":"Most Popular",
            "price": "100/Month",
            "features": [
              "Gain unlimited access to all the content we have to offer",
              "View unlimited Contacts",
              "View Unlimited Images",
              "View Websites"
            ]
          },
          {
            "planName": "Gold",
            "planSlogo":"Value for Money",
            "price": "2000/Year",
            "features": [
              "Gain unlimited access to all the content we have to offer"
            ]
          }
        ];
      });
    }
    else{
      setState(() {
        planDetails = [
          {
            "planName": "Silver",
            "planSlogo":"Great Place To Start",
            "price": "1000",
            "features": [
              "Continue to Limited Access at no cost","List Your Dental Clinic Without images and Location Link"
            ]
          },
          {
            "planName": "Gold",
            "planSlogo":"Most Popular",
            "price": "2000",
            "features": [
              "Gain unlimited access to all the content we have to offer",
              "View unlimited Contacts",
              "View Unlimited Images",
              "View Websites"
            ]
          },
          {
            "planName": "Platinum",
            "planSlogo":"Value for Money",
            "price": "4000",
            "features": [
              "Gain unlimited access to all the content we have to offer"
            ]
          }
        ];
      });
    }
  }
}
