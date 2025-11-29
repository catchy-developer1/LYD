import 'package:flutter/material.dart';
import 'package:locate_your_dentist/api/api.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_bottom_navigation.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';
import 'package:locate_your_dentist/modules/dashboard/jobController.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

// class JobDetailsPage extends StatefulWidget {
//   const JobDetailsPage({super.key});
//
//   @override
//   State<JobDetailsPage> createState() => _JobDetailsPageState();
// }
//
// class _JobDetailsPageState extends State<JobDetailsPage> {
//   final String jobTitle = "Senior Dental Assistant";
//   final String jobType = "Full-time";
//   final String location = "Tambaram, Chengalpattu, Tamil Nadu";
//   final String companyName = "Bright Smile Dental Clinic";
//   final String jobDescription =
//       "We are looking for a passionate Dental Assistant to join our team. "
//       "The candidate will assist dentists during procedures, manage patient care, "
//       "and ensure sterilization of instruments.";
//   final String companyDescription = "Bright Smile Dental Clinic has been providing quality dental care for over 10 years, "
//       "specializing in cosmetic and general dentistry. We value patient care and professional growth.";
//   final String salary = "₹25,000 - ₹35,000 / month";
//   final jobController=Get.put(JobController());
// //   final String? profileId = Get.arguments?['id'];
// //
// // void initState() {
// //     super.initState();
// //     jobController.getJobsById(Api.userInfo.read('selectUserId'),"false",context);
// //   }
//   @override
//   Widget build(BuildContext context) {
//     double size = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       body: GetBuilder<JobController>(
//         builder: (controller) {
//           if (controller.isLoading == true) {
//             return const Center(
//               child: CircularProgressIndicator(),
//             );
//           }
//
//           if (controller.job.isEmpty) {
//             return Center(
//               child: Text(
//                 'No job found',
//                 style: AppTextStyles.caption(context),
//               ),
//             );
//           }
//             return CustomScrollView(
//             slivers: [
//               SliverAppBar(
//                 pinned: true,
//                 expandedHeight: size*0.4,
//                 backgroundColor: AppColors.primary,iconTheme: const IconThemeData(color: AppColors.white),
//                 flexibleSpace: FlexibleSpaceBar(
//                   titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
//                   title: Text(
//                       controller.job.first.jobTitle.toString(),
//                       style: AppTextStyles.body(context,fontWeight: FontWeight.bold,color: AppColors.white)),
//                   background: Container(
//                     decoration: const BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [AppColors.primary, AppColors.primary,],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//
//               SliverToBoxAdapter(
//                 child: Padding(
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           Icon(Icons.work_outline, color: AppColors.primary,size: size*0.06,),
//                           const SizedBox(width: 6),
//                           Text(   controller.job.first.jobType.toString(),
//                               style: AppTextStyles.caption(context,fontWeight: FontWeight.bold,color: AppColors.black)),
//
//                           const SizedBox(width: 16),
//                           Icon(Icons.location_on, color: Colors.redAccent,size: size*0.06,),
//                           const SizedBox(width: 6),
//                           Expanded(
//                             child: Text( "${controller.job.first.city.toString()},${controller.job.first.district.toString()},${controller.job.first.state.toString()}",
//
//                                 style: AppTextStyles.caption(context,fontWeight: FontWeight.normal,color: AppColors.black)),
//
//                           ),
//                         ],
//                       ),
//
//                       const SizedBox(height: 16),
//
//                       Row(
//                         children: [
//                           Icon(Icons.apartment, color: Colors.orangeAccent,size: size*0.06,),
//                           const SizedBox(width: 6),
//                           Text( controller.job.first.orgName.toString(),
//                               style: AppTextStyles.body(context,fontWeight: FontWeight.bold,color: AppColors.primary)),
//                         ],
//                       ),
//
//                       const SizedBox(height: 24),
//
//                        Text(
//                         "Job Description",
//                           style: AppTextStyles.body(context,fontWeight: FontWeight.bold,color: AppColors.black)),
//
//                       const SizedBox(height: 8),
//                       Text(
//                           controller.job.first.jobDescription.toString(),
//                           style: AppTextStyles.caption(context,fontWeight: FontWeight.normal,color: AppColors.black,height: 1.5)),
//
//
//                       const SizedBox(height: 24),
//
//                        Text(
//                         "Company Description",
//                           style: AppTextStyles.body(context,fontWeight: FontWeight.bold,color: AppColors.black)),
//
//                       const SizedBox(height: 8),
//                       Text(
//                           controller.job.first.jobDescription.toString(),
//                           style: AppTextStyles.caption(context,fontWeight: FontWeight.normal,color: AppColors.black,height: 1.5)),
//
//
//                       const SizedBox(height: 24),
//
//                       Row(
//                         children: [
//                            Icon(Icons.attach_money,
//                               color: Colors.green, size: size*0.05),
//                           const SizedBox(width: 6),
//                           Text("Salary:₹${controller.job.first.salary.toString()}",
//                               style: AppTextStyles.caption(context,fontWeight: FontWeight.bold,color: AppColors.black,)),
//
//                         ],
//                       ),
//
//                       const SizedBox(height: 30),
//
//                       Center(
//                         child: SizedBox(
//                           width: size*0.5,
//                           child: ElevatedButton(
//                             onPressed: () {
//                              jobController.applyJobsJobSeekers(controller.job.first.jobId.toString(),Api.userInfo.read('userId')??"",controller.job.first.userType.toString(),context);
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: AppColors.primary,
//                               padding: const EdgeInsets.symmetric(vertical: 16),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(30),
//                               ),
//                               elevation: 5,
//                             ),
//                             child:  Text(
//                               "Apply Now",
//                                 style: AppTextStyles.body(context,fontWeight: FontWeight.bold,color: AppColors.white,)),
//
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 40),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           );
//         }
//       ),
//       bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),
//
//     );
//   }
// }
//


// class ViewJobPage extends StatefulWidget {
//   const ViewJobPage({super.key});
//
//   @override
//   State<ViewJobPage> createState() => _ViewJobPageState();
// }
//
// class _ViewJobPageState extends State<ViewJobPage> {
//   final loginController=Get.put(LoginController());
//   final jobController=Get.put(JobController());
//   @override
//   Widget build(BuildContext context) {
//     double size=MediaQuery.of(context).size.width;
//     return Scaffold(
//       body: DefaultTabController(
//         length: 2,
//         child:  GetBuilder<JobController>(
//             builder: (controller){
//               return SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(10),
//                    child: Image.network('htttp',
//                    height: size*0.65,
//                      width: size,
//                      errorBuilder: (context, error, stackTrace) {
//                        // Show a placeholder on error
//                        return Image.asset(
//                            'assets/images/hospital.jpg',
//                            fit: BoxFit.cover,
//                            width: size,
//                            height: size * 0.65);
//                      },
//                    )
//                   ),
//                   Container(
//                     clipBehavior: Clip.antiAlias,
//                     width: size,
//                     decoration: BoxDecoration(borderRadius: BorderRadius.only(topRight: Radius.circular(30),topLeft: Radius.circular(30))),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Center(
//                           child: Text(
//                               jobController.job.first.jobTitle.toString(),
//                               style: AppTextStyles.body(context,fontWeight: FontWeight.bold,color: AppColors.black)),
//                         ),
//                         SizedBox(height: size*0.02,),
//                         Center(
//                           child: Text( "${jobController.job.first.city.toString()},${jobController.job.first.district.toString()},${jobController.job.first.state.toString()}",
//
//                               style: AppTextStyles.caption(context,fontWeight: FontWeight.normal,color: AppColors.grey)),
//                         ),
//                         SizedBox(height: size*0.03,),
//
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(
//                               " Posted On ${  DateFormat('MMM dd, yyyy').format(DateTime.parse(jobController.job.first.createdDate.toString()))}",
//                                 style: AppTextStyles.caption(context,fontWeight: FontWeight.normal,color: AppColors.grey)),
//                             Text(
//                                 jobController.job.first.totalApplicants.toString(),
//                                 style: AppTextStyles.caption(context,fontWeight: FontWeight.normal,color: AppColors.grey)),
//                             Text(
//                                 jobController.job.first.jobType.toString(),
//                                 style: AppTextStyles.caption(context,fontWeight: FontWeight.normal,color: AppColors.grey)),
//                           ],
//                         ),
//                         SizedBox(height: size*0.03,),
//
//                         GetBuilder<JobController>(
//                             builder: (controller){
//                               return Container(
//                                 height: size*0.12,
//                                 margin: const EdgeInsets.symmetric(horizontal: 20),
//                                 decoration: BoxDecoration(borderRadius: const BorderRadius.all(Radius.circular(10),),
//                                     color: Colors.grey.shade100
//                                 ),
//                                 child: TabBar(
//                                   indicatorSize: TabBarIndicatorSize.tab,
//                                   dividerColor: Colors.transparent,
//                                   indicator: BoxDecoration(color: AppColors.primary,borderRadius: BorderRadius.circular(10),
//                                   ),
//                                   labelColor: AppColors.white,
//                                   unselectedLabelColor: AppColors.black,
//                                   tabs: const [
//                                     Tab(
//                                       child: Row(
//                                         mainAxisAlignment: MainAxisAlignment.center,
//                                         children: [
//                                           Text('Job  Description'),
//                                         ],
//                                       ),
//                                     ),
//                                     Tab(
//                                       child: Row(
//                                         mainAxisAlignment: MainAxisAlignment.center,
//                                         children: [
//                                           Text('Company Description',)
//                                         ],
//                                       ),
//                                     )
//                                   ],
//                                 ),
//                               );
//                             }
//                         ),
//                        Column(children: [
//                         Text(
//                             "Job Description",
//                             style: AppTextStyles.body(context,fontWeight: FontWeight.bold,color: AppColors.black)),
//
//                         const SizedBox(height: 8),
//                         Text(
//                             jobController.job.first.jobDescription.toString(),
//                             style: AppTextStyles.caption(context,fontWeight: FontWeight.normal,color: AppColors.black,height: 1.5)),
//                              ]),
//
//                         const SizedBox(height: 24),
//             Column(children: [
//
//                         Text(
//                             "Clinic Description",
//                             style: AppTextStyles.body(context,fontWeight: FontWeight.bold,color: AppColors.black)),
//
//                         const SizedBox(height: 8),
//                         Text(
//                             jobController.job.first.jobDescription.toString(),
//                             style: AppTextStyles.caption(context,fontWeight: FontWeight.normal,color: AppColors.black,height: 1.5)),
//             ]),
//                         Center(
//                           child: SizedBox(
//                             width: size*0.5,
//                             child: ElevatedButton(
//                               onPressed: () {
//                                 jobController.applyJobsJobSeekers(jobController.job.first.jobId.toString(),Api.userInfo.read('userId')??"",jobController.job.first.userType.toString(),context);
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: AppColors.primary,
//                                 padding: const EdgeInsets.symmetric(vertical: 16),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(30),
//                                 ),
//                                 elevation: 5,
//                               ),
//                               child:  Text(
//                                   "Apply Now",
//                                   style: AppTextStyles.body(context,fontWeight: FontWeight.bold,color: AppColors.white,)),
//
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                 ],
//               ),
//             );
//           }
//         ),
//       ),
//     );
//   }
// }
class ViewJobPage extends StatefulWidget {
  const ViewJobPage({super.key});

  @override
  State<ViewJobPage> createState() => _ViewJobPageState();
}

class _ViewJobPageState extends State<ViewJobPage> {
  final loginController = Get.put(LoginController());
  final jobController = Get.put(JobController());

  @override
  Widget build(BuildContext context) {
    double size = MediaQuery.of(context).size.width;

    return Scaffold(
      body: DefaultTabController(
        length: 2,
        child: GetBuilder<JobController>(
          builder: (controller) {
            if (controller.job.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            final job = controller.job.first;

            return SingleChildScrollView(
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Job Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        job.image ?? '',
                        height: size * 0.65,
                        width: size,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return ClipRRect(
                            child: Image.asset(
                              'assets/images/Dental_clinic.jpg',
                              fit: BoxFit.cover,
                              width: size,
                              height: size * 0.65,
                            ),
                          );
                        },
                      ),
                    ),
                
                    // Job Info Container
                    Container(
                      clipBehavior: Clip.antiAlias,
                      width: size,
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(60),
                          topLeft: Radius.circular(60),
                        ),
                        color: Colors.white,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Job Title
                          Center(
                            child: Text(
                              job.jobTitle ?? '',
                              style: AppTextStyles.body(
                                  context,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.black),
                            ),
                          ),
                          const SizedBox(height: 8),
                
                          // Location
                          Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                            Icon(Icons.place,color: AppColors.grey,size: size*0.05,),
                          Center(
                            child: Text(
                              "${job.city ?? ''}, ${job.district ?? ''}, ${job.state ?? ''}",
                              style: AppTextStyles.caption(
                                  context,
                                  fontWeight: FontWeight.normal,
                                  color: AppColors.grey),
                            ),
                          ),]),
                          const SizedBox(height: 10),

                          // Posted date, Applicants, Job Type
                          Row(
                            children: [
                              Text(
                                "Posted On ${job.createdDate != null ? DateFormat('MMM dd, yyyy').format(job.createdDate!) : ''}",
                                style: AppTextStyles.caption(
                                    context,
                                    fontWeight: FontWeight.normal,
                                    color: AppColors.grey),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                "Applicants: ${job.totalApplicants ?? 0}",
                                style: AppTextStyles.caption(
                                    context,
                                    fontWeight: FontWeight.normal,
                                    color: AppColors.grey),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                decoration: BoxDecoration(color: AppColors.primary,borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      job.jobType ?? '',
                                      style: AppTextStyles.caption(
                                          context,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Center(
                            child: Text(
                              "Salary :${job.salary ?? ''}",
                              style: AppTextStyles.caption(
                                  context,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.black),
                            ),
                          ),
                          const SizedBox(height: 26),
                          const TabBar(
                            // indicator: BoxDecoration(
                            //   color: AppColors.primary,
                            //   borderRadius: BorderRadius.circular(10),
                            // ),
                            indicatorColor: AppColors.primary,
                            indicatorWeight: 3,                     // Thickness of the underline
                            labelColor: AppColors.black,
                            unselectedLabelColor: AppColors.black,
                            tabs: [
                              Tab(text: 'Job Description'),
                              Tab(text: 'Clinic Description'),
                            ],
                          ),
                
                          // Tab Views
                          SizedBox(
                            height: size*0.5,
                            child: TabBarView(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    job.jobDescription ?? '',
                                    style: AppTextStyles.caption(
                                        context,
                                        fontWeight: FontWeight.normal,
                                        color: AppColors.black,
                                        height: 1.5),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    job.companyDescription ?? 'A clinic (or outpatient clinic or ambulatory care clinic) is a health facility that is primarily focused on the care of outpatients. Clinics can be privately operated or publicly managed and funded. They typically cover the primary care needs of populations in local communities, in contrast to larger hospitals which offer more specialized treatments and admit inpatients for overnight stays.',
                                    style: AppTextStyles.caption(
                                        context,
                                        fontWeight: FontWeight.normal,
                                        color: AppColors.black,
                                        height: 1.5),
                                  ),
                                ),
                              ],
                            ),
                          ),
                
                          const SizedBox(height: 14),
                
                          // Apply Button
                          Center(
                            child: SizedBox(
                              width: size * 0.5,
                              child: ElevatedButton(
                                onPressed: () {
                                  jobController.applyJobsJobSeekers(
                                    job.jobId ?? '',
                                    Api.userInfo.read('userId') ?? '',
                                    job.userType ?? '',
                                    context,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  padding:
                                  const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  elevation: 5,
                                ),
                                child: Text(
                                  "Apply Now",
                                  style: AppTextStyles.body(
                                      context,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.white),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),
    );
  }
}
