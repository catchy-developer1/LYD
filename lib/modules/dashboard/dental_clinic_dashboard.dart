import 'package:flutter/material.dart';
import 'package:locate_your_dentist/api/api.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_bottom_navigation.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:locate_your_dentist/common_widgets/common_widget_all.dart';
import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';
import 'package:locate_your_dentist/modules/dashboard/jobController.dart';
import 'package:locate_your_dentist/utills/constants.dart';
import 'package:get/get.dart';

class DentalClinicDashboard extends StatefulWidget {
  const DentalClinicDashboard({super.key});
  @override
  State<DentalClinicDashboard> createState() => _DentalClinicDashboardState();
}
class _DentalClinicDashboardState extends State<DentalClinicDashboard> {
  final TextEditingController searchController=TextEditingController();
  final jobController=Get.put(JobController());
  final loginController=Get.put(LoginController());
  List<String> title=["Dental Shop","Dental Lab","Dental Mechanic","Dental Consultant","Job Posts/Webinars"];
  void initState() {
    super.initState();
    jobController.getJobListAdmin(context);
    jobController.getWebinarListAdmin(context);
  }
  @override
  Widget build(BuildContext context) {
    double size=MediaQuery.of(context).size.width;
    return  Scaffold(
      backgroundColor: AppColors.backGroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: true,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            radius: size * 0.13,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: _buildProfileImage(size),
            ),
          ),
        ),
        centerTitle: false,
        title: Column(
          mainAxisAlignment:MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome',
              style: AppTextStyles.body(context,
                  color: AppColors.black,fontWeight: FontWeight.bold),
            ),
            Text(
              "Smiley Dental Clinic ",
              //(Api.userInfo.read('name') ?? "").toString(),
              style: AppTextStyles.caption(context,
                  color: AppColors.grey, fontWeight: FontWeight.w400),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.notifications_none,
              color: AppColors.black,
              size: size * 0.08,
            ),
            onPressed: () => Get.toNamed('/notificationPage'),
          )
        ],
      ),
      body:  GetBuilder<JobController>(
        builder: (controller) {
          return DefaultTabController(
            length: 2,
            child: SingleChildScrollView(
                child: Padding(
            padding:  const EdgeInsets.all(10.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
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
                              //loginController.getProfileDetails('', '', '', '', value,context);
                            },
                          ),
                        ),

                        Card(
                          elevation: 2,color: AppColors.white,
                          child: Center(
                            child: IconButton(
                              onPressed: () {
                               // _scaffoldKeyUser.currentState!.openDrawer();
                              },
                              icon:  Icon(Icons.filter_list, color: Colors.black, size: size*0.06),
                              splashRadius: 22,
                            ),
                          ),
                        ),

                      ],
                    ),
                  ),
                ),
                SizedBox(height: size*0.02,),

                Text('What you Want?',style: AppTextStyles.subtitle(context,color: AppColors.black),),
                SizedBox(height: size*0.02,),
                SizedBox(
                  height: size * 0.46,
                  child: ListView.builder(
                    itemCount: title.length,
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    itemBuilder: (BuildContext context, int index) {
                      return GestureDetector(
                        onTap: (){
                          print(title);
                          if(title[index]=="Job Posts/Webinars") {
                          Get.toNamed('/createJobAdminPage');

                          }
                          else {
                            loginController.getProfileDetails(
                              title[index],
                              '',
                              '',
                              '', '',
                              context,
                            );
                            Get.toNamed('/userTypeListPage');
                          }
                          print(title[index]);
                        },
                        child: Container(
                          width: size * 0.43,
                          margin: const EdgeInsets.only(right: 15),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(14),
                              topRight: Radius.circular(14),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [

                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
                                child: Image.asset(
                                  imgUserType(title[index]),
                                  height: size * 0.34,
                                  width: size * 0.45,
                                  fit: BoxFit.cover,
                                ),
                              ),

                             // SizedBox(height: size * 0.02),
                              Container(
                                width:double.infinity,
                                height: size*0.12,
                                color:AppColors.primary,
                                child: Center(
                                  child: Text(
                                    title[index],
                                    textAlign: TextAlign.center,
                                    style: AppTextStyles.caption(
                                      context,
                                      color: AppColors.white,fontWeight: FontWeight.bold
                                      //fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),

                             // SizedBox(height: size * 0.015),

                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // SizedBox(
                //  height: size*0.46,
                //   child: ListView.builder(
                //       itemCount: title.length,
                //       scrollDirection: Axis.horizontal,
                //       shrinkWrap: true,
                //       //physics: const NeverScrollableScrollPhysics(),
                //       itemBuilder: (BuildContext context, int index) {
                //        // final doctor = doctors[index];
                //         return Padding(
                //           padding: const EdgeInsets.all(8.0),
                //           child: Container(                          height: size*0.48,
                //
                //             decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),color: Colors.grey.shade100,),
                //             child: Padding(
                //               padding: const EdgeInsets.all(5.0),
                //               child: Container(
                //               height: size*0.44,
                //               width: size*0.42,
                //               child: Column(
                //                 children: [
                //                   ClipRRect(
                //                     borderRadius: BorderRadius.circular(10),
                //                     child: Image.asset(
                //                       //"Dental Shop",
                //                       imgUserType(title[index]),
                //                         width: size * 0.34,
                //                         height: size * 0.34,
                //                         fit: BoxFit.cover,
                //
                //                     ),
                //                   ),
                //                   SizedBox(height: size*0.01,),
                //                   Center(child: Text(title[index],style: AppTextStyles.body(context,color: AppColors.black,fontWeight: FontWeight.bold),))
                //                 ],
                //               ),
                //               ),
                //             ),
                //           ),
                //         );
                //       }
                //   ),
                // ),
                SizedBox(height: size * 0.02),

                Text('Jobs & Webinars',style: AppTextStyles.subtitle(context,color: AppColors.black),),
                SizedBox(height: size*0.02,),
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
                  height: MediaQuery.of(context).size.height * 0.55,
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
          );
        }
      ),
      bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),
    );
  }
}
Widget _buildProfileImage(double size) {
  final imagePath = Api.userInfo.read('profileImage');
  if (imagePath == null || imagePath.toString().trim().isEmpty ||
      imagePath.toString().toLowerCase() == "null") {
    return Image.asset(
      'assets/images/lp3.jpg',
      width: size * 0.28,
      height: size * 0.28,
      fit: BoxFit.cover,
    );
  }

  final fullUrl = "${AppConstants.baseUrl}$imagePath";

  return Image.network(
    fullUrl,
    width: size * 0.28,
    height: size * 0.28,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) {
      return Image.asset(
        'assets/images/lp3.jpg',
        width: size * 0.28,
        height: size * 0.28,
        fit: BoxFit.cover,
      );
    },
  );
}
class JobCard extends StatelessWidget {
  final String title;
  final String description;
  final String jobType;
  final String appliedCount;
  final String postedAgo;
  final String status;
  final Color statusColor;
  final double size;

  const JobCard({
    super.key,
    required this.title,
    required this.description,
    required this.jobType,
    required this.appliedCount,
    required this.postedAgo,
    required this.status,
    required this.statusColor,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size * 0.4,
      width: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200, width: 0.4),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,softWrap: true,
                  style: AppTextStyles.body(
                    context,
                    color: AppColors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  jobType ??" ",softWrap: true,
                  style: AppTextStyles.caption(
                    context,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            SizedBox(height: size * 0.01),
            Text(
              description,
              softWrap: true,maxLines: 2,
              style: AppTextStyles.caption(context, color: AppColors.black,fontWeight: FontWeight.normal),
            ),

            Divider(color: AppColors.grey, thickness: 0.3),

            SizedBox(height: size * 0.01),
            Row(
              children: [
                Text(
                  "$appliedCount Applied",
                  style: AppTextStyles.body(context, color: AppColors.black),
                ),
               // SizedBox(width: size * 0.03),
               const VerticalDivider(color: AppColors.black,
                thickness: 2,),
                Text(
                  "$postedAgo",
                  style: AppTextStyles.caption(context, color: AppColors.grey),
                ),

                const Spacer(),
                Container(
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  child: Text(
                    status,
                    style: AppTextStyles.caption(
                      context,
                      color: AppColors.black,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

