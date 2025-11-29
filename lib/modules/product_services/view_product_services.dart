import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_bottom_navigation.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';

class ViewListServices extends StatefulWidget {
  const ViewListServices({super.key});

  @override
  State<ViewListServices> createState() => _ViewListServicesState();
}

class _ViewListServicesState extends State<ViewListServices> {
  @override

  List<Map<String,dynamic>> serviceList=
  [
    {"image":"assets/images/dental_implants.jpg","serviceTitle":"Denture Making","price":"3000"},
    {"image":"assets/images/dental_implants.jpg","serviceTitle":"Implant making","price":"5000"},
    {"image":"assets/images/dental_implants.jpg","serviceTitle":"Denture Braces","price":"1000"},
  ];
  Widget build(BuildContext context) {
    double size=MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(centerTitle: false,backgroundColor: AppColors.primary,
        automaticallyImplyLeading: true,
        iconTheme: const IconThemeData(color: AppColors.white),
        title: Text('View Lists',style: AppTextStyles.headline(context,color: AppColors.white),),),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Padding(
                padding:  const EdgeInsets.all(10.0),
                child: ListView.builder(
                    itemCount: serviceList.length,
                    shrinkWrap: true,
                    itemBuilder: (context,index) {
                      final service=serviceList[index];
                      return Padding(
                        padding:  const EdgeInsets.all(10.0),
                        child: Container(
                          decoration: BoxDecoration(color: AppColors.white,borderRadius: BorderRadius.circular(10)),
                          child: Row(
                            //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                             crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: Image.asset(
                                      service['image'],height: size*0.4,width: size*0.4,)),
                              ),
                              SizedBox(width: size*0.04,),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Align(
                                    alignment: Alignment.topLeft,
                                    child: SizedBox(
                                      height:size*0.08,
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          TextButton(onPressed: (){}, child: Text('Edit',style: AppTextStyles.caption(context,color: Colors.blueAccent,fontWeight: FontWeight.bold),)),
                                          SizedBox(width: size*0.02,),
                                          TextButton(onPressed: (){}, child: Text('Delete',style: AppTextStyles.caption(context,color: Colors.blueAccent,fontWeight: FontWeight.bold),)),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Text(service['serviceTitle'],softWrap: true, style: AppTextStyles.caption(
                                      context, color: AppColors.black,fontWeight: FontWeight.bold),),
                                 SizedBox(height: size*0.01,),
                                  Text("Starts from ₹${service['price']}",softWrap: true, style: AppTextStyles.caption(
                                      context, color: AppColors.black),),
                                  SizedBox(height: size*0.01,),

                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),
    );
  }
}
