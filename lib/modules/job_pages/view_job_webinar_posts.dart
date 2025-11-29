import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/common_bottom_navigation.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:locate_your_dentist/common_widgets/common_widget_all.dart';
import 'package:locate_your_dentist/modules/dashboard/dental_clinic_dashboard.dart';
import 'package:locate_your_dentist/modules/dashboard/jobController.dart';
import 'package:get/get.dart';
import '../../common_widgets/color_code.dart';


class ViewJobWebinar extends StatefulWidget {
  const ViewJobWebinar({super.key});

  @override
  State<ViewJobWebinar> createState() => _ViewJobWebinarState();
}

class _ViewJobWebinarState extends State<ViewJobWebinar> {
  final jobController=Get.put(JobController());
  @override
  Widget build(BuildContext context) {
    double size=MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: AppBar(title: Text('Job Posts / Webinars',style: AppTextStyles.subtitle(context,color: AppColors.white),),
        backgroundColor: AppColors.primary,iconTheme: const IconThemeData(color: AppColors.white),
      ),
      body: DefaultTabController(
        length: 2,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("My Posts",style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.bold,color: Colors.black),),

                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    height: size*0.2,
                    width: size,
                    decoration: BoxDecoration(
                        color: AppColors.white,
                        border: Border.all(color: AppColors.white,),borderRadius: BorderRadius.circular(10)),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              Text("Total Applicants",style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.bold,color: Colors.grey),),
                              const SizedBox(height: 10,),
                              Text("10",style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.bold,color: Colors.black),),
                            ],
                          ),
                          const VerticalDivider(
                            width: 20,
                            thickness: 2,
                            color: Colors.grey,
                          ),
                          Column(
                            children: [
                              Text("Shortlisted",style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.bold,color: Colors.grey),),
                              const SizedBox(height: 10,),
                              Text("3",style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.bold,color: Colors.black),),
                            ],
                          ),
                          const VerticalDivider(
                            width: 20,
                            thickness: 2,
                            color: Colors.grey,
                          ),
                          Column(
                            children: [
                              Text("Rejected",style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.bold,color: Colors.grey),),
                              const SizedBox(height: 10,),
                              Text("4",style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.bold,color: Colors.black),),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: () {
                   Get.toNamed('/createJobAdminPage');
                    },
                    child: Text("Create Job/Webinars",style: TextStyle(fontSize: size*0.033,decoration:TextDecoration.underline,color:AppColors.primary,fontWeight: FontWeight.bold,),),
                  ),
                ),

                GetBuilder<JobController>(
                    builder: (controller){
                      return Container(
                        height: size*0.12,
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(borderRadius: const BorderRadius.all(Radius.circular(10),),
                            color: Colors.grey.shade100
                        ),
                        child: TabBar(
                          indicatorSize: TabBarIndicatorSize.tab,
                          dividerColor: Colors.transparent,
                          indicator: BoxDecoration(color: AppColors.primary,borderRadius: BorderRadius.circular(10),
                          ),
                          labelColor: AppColors.white,
                          unselectedLabelColor: AppColors.black,
                          tabs: const [
                            Tab(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text('Jobs'),
                                ],
                              ),
                            ),
                            Tab(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text('Webinars',)
                                ],
                              ),
                            )
                          ],
                        ),
                      );
                    }
                ),

                SizedBox(
                  height: MediaQuery.of(context).size.height * 1,
                  child: TabBarView(
                      children: [
                        SizedBox(
                          height: size,
                          child: ListView.builder(
                            itemCount: jobController.jobList.length,
                            padding: const EdgeInsets.all(12),
                            itemBuilder: (context, index) {
                              final jobs=jobController.jobList[index];
                              final created = DateTime.parse(jobs.createdDate.toString());
                              final postedAgo = timeAgo(created);
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: GestureDetector(
                                  onTap: (){
                                    jobController.getJobsById(jobs.jobId.toString(), jobs.isActive.toString(), context);
                                    Get.toNamed('/jobViewProfilePage');
                                  },
                                  child: JobCard(
                                    title: jobs.jobTitle.toString(),
                                    description: jobs.jobDescription.toString(),
                                    jobType: jobs.jobType.toString(),
                                    appliedCount: jobController.jobList.length.toString(),
                                    postedAgo: postedAgo,
                                    status:jobs.isActive.toString()=="true"? "Open": "Close",
                                    statusColor: jobs.isActive.toString()=="true"?Colors.lightGreen:Colors.redAccent,
                                    size: size,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),



                        SizedBox(
                          height: size,
                          child: ListView.builder(
                            itemCount: jobController.webinarList.length,

                            padding: const EdgeInsets.all(12),
                            itemBuilder: (context, index) {
                              final webinars=jobController.webinarList[index];
                              final created = DateTime.parse(webinars.createdDate.toString());
                              final postedAgo = timeAgo(created);
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: GestureDetector(
                                  onTap: (){
                                    Get.toNamed('/viewWebinarPage');
                                  },
                                  child: JobCard(
                                    title: webinars.webinarTitle.toString(),
                                    description: webinars.webinarDescription.toString(),
                                    jobType: "",
                                    appliedCount: jobController.webinarList.length.toString(),
                                    postedAgo: postedAgo,
                                    status:webinars.isActive.toString()=="true"? "Open": "Close",
                                    statusColor: webinars.isActive.toString()=="true"?Colors.lightGreen:Colors.redAccent,
                                    size: size,
                                  ),
                                ),
                              );
                            },
                          ),
                        )
                      ]),
                )
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),
    );
  }
}
