import 'package:flutter/material.dart';
import 'package:locate_your_dentist/api/api.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_bottom_navigation.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:locate_your_dentist/model/jobSeekers_model.dart';
import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';
import 'package:locate_your_dentist/modules/dashboard/jobController.dart';
import 'package:locate_your_dentist/modules/dashboard/slider_images_dashboard.dart';
import 'package:locate_your_dentist/modules/profiles/job_detail_viewPage.dart';
import 'package:locate_your_dentist/modules/profiles/jobseeker_viewprofile.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:locate_your_dentist/utills/constants.dart';


class JobSeekerDashboard extends StatefulWidget {
  const JobSeekerDashboard({Key? key}) : super(key: key);
  @override
  State<JobSeekerDashboard> createState() => _JobSeekerDashboardState();
}
class _JobSeekerDashboardState extends State<JobSeekerDashboard> {
  @override
  final List<Job> jobs = [
    Job(
      companyName: "Healthy Smile",
      jobType: "Full Time",
      jobTitle: "Senior Oral Surgeon",
      location: "Porur, Chennai",
      salary: "15,000 - 20,000",
      appliedCount: "184 Applied",
    ),
    Job(
      companyName: "Dental Care",
      jobType: "Part Time",
      jobTitle: "Junior Dentist",
      location: "Anna Nagar, Chennai",
      salary: "20,000 - 30,000",
      appliedCount: "95 Applied",
    ),
    Job(
      companyName: "Bright Clinic",
      jobType: "Remote",
      jobTitle: "Dental Assistant",
      location: "Tambaram, Chennai",
      salary: "18,000 - 25,000",
      appliedCount: "210 Applied",
    ),
    Job(
      companyName: "Ortho Life",
      jobType: "Contract",
      jobTitle: "Orthodontist",
      location: "Velachery, Chennai",
      salary: "30,000 - 50,000",
      appliedCount: "67 Applied",
    ),
    Job(
      companyName: "Smile Experts",
      jobType: "Full Time",
      jobTitle: "Head Surgeon",
      location: "Guindy, Chennai",
      salary: "40,000 - 60,000",
      appliedCount: "142 Applied",
    ),
  ];
  final List<Color> mildColors = [
    const Color(0xFFE8F0FE),
    const Color(0xFFE9F7EF),
    const Color(0xFFFFF4E6),
    const Color(0xFFFDEEEF),
    const Color(0xFFF3EAFB),
    const Color(0xFFF7F7F7),
  ];
  final TextEditingController searchController=TextEditingController();
  final jobController=Get.put(JobController());
  final loginController=Get.put(LoginController());
  int currentIndex=0;
  bool?isSelected;

  List<String> title=["Dental Shop","Dental Lab","Dental Mechanic","Dental Consultant","Job Posts/Webinars"];
 @override
  void initState() {
    super.initState();
    jobController.getJobListJobSeekers(" ",context);
    jobController.getJobSeekersAppliedLists(Api.userInfo.read('userId')??"",context);
 }
  Widget build(BuildContext context) {
    double size=MediaQuery.of(context).size.width;
      return Scaffold(
        backgroundColor: Colors.grey.shade100,
        appBar: AppBar(
          centerTitle: false,backgroundColor: Colors.white,elevation: 0,
          automaticallyImplyLeading: false,
          title: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome Back',style: TextStyle(fontSize: size*0.04,fontWeight: FontWeight.bold,color: Colors.black,),),
              Text('Saswanth',style: TextStyle(fontSize: size*0.03,fontWeight: FontWeight.normal,color: Colors.grey),),
            ],
          ),
          leading: Padding(
            padding: const EdgeInsets.all(5.0),
            child: GestureDetector(
              onTap: (){
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (context) =>  const JobSeekerProfilePage(),
                  ),
                );
              },
              child: CircleAvatar(backgroundColor: Colors.white,
                radius: size*0.08 ,
                    backgroundImage: const NetworkImage('https://fastly.picsum.photos/id/640/200/300.jpg?hmac=wFv1Wyd-STy0zsr2E2USifr--6VcaWg6pOhzelisMIg',
                    ),
                //   icon: Icon(Icons.notifications,color: Colors.black,size: size*0.08,),
                // ),
              ),
            ),
          ),
          actions:[ CircleAvatar(              radius: size*0.1,backgroundColor: Colors.black,
            child: CircleAvatar(backgroundColor: Colors.white,
              radius: size*0.09  ,child: IconButton(
              onPressed: (){},
              icon: Icon(Icons.notifications,color: Colors.black,size: size*0.08,),
            ),
            ),
          ),]
        ),
        body: GetBuilder<JobController>(
          builder: (controller) {
            return SingleChildScrollView(
            child:Padding(
            padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                //mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text('Let Find a Job',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black,fontSize: size*0.05),),
                  Text('With LYD',textAlign:TextAlign.start, style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black,fontSize: size*0.05),),
                  const SizedBox(height: 10),
                  Row(
            children: [
            Expanded(
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
              hintText: "Search your jobs by name,area...",
              hintStyle: AppTextStyles.caption(context,color: AppColors.grey,fontWeight: FontWeight.normal),
              prefixIcon:  Icon(Icons.search,color: AppColors.grey,size: size*0.05,),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
              onChanged: (value) {
                print("Search text: $value");
                jobController.getJobListJobSeekers(searchController.text.toString() ,context);
                Get.toNamed('/filterPageJobSeekersPage');
              },
            ),
                  ),

                const SizedBox(width: 10),

                Container(
                height: size*0.12,
                width: size*0.15,
                decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                icon: const Icon(Icons.filter_list, color: Colors.black),
                onPressed: () {},
                ),
                )
                ],
                ),
                  const SizedBox(height: 10),
                  Text('Popular Clinics' ,style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.normal,color: Colors.grey),),
                  const SizedBox(height: 15),
                  const DashboardCarousel(
                    imageList: [
                      "assets/images/addImg5.png",
                      "assets/images/addimg1.jpeg",
                      "assets/images/addimg2.jpg",
                      "assets/images/addimg3.jpg",
                      "assets/images/addimg4.jpg"
                    ],
                  ),
                  Text('Find your Top Jobs',style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.normal,color: Colors.grey),),
                  const SizedBox(height: 10),
                  if(jobController.jobListJobSeekers.isEmpty)
                    Center(child: Text('No Job found',style: AppTextStyles.caption(context),),),
                  if(jobController.isLoading==true)
                    const CircularProgressIndicator(color: AppColors.primary,),

                  if(jobController.jobListJobSeekers.isNotEmpty)

                    SizedBox(
                  height: size*0.57,
                  child: ListView.builder(
              itemCount: jobController.jobListJobSeekers.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: ( BuildContext context,int index) {
                final Jobs=jobController.jobListJobSeekers[index];
                //print('${AppConstants.baseUrl}${Jobs.image}');
            return Padding(
              padding: const EdgeInsets.all(10.0),
              child: GestureDetector(
                onTap: (){
                  jobController.getJobsById(Jobs.jobId!, Jobs.isActive.toString(), context);
                  Get.toNamed('/jobViewProfilePage');
                   isSelected = currentIndex == index;
                },
                child: Container(
                  height: size*0.6,
                    width: size*0.8,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),
                      color: AppColors.white,border: Border.all(color: AppColors.primary,width: 1.5)
                      //color: mildColors[index % 5],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: size * 0.063,
                                backgroundColor: AppColors.primary,
                                child: ClipOval(
                                  child: Image.network(
                                    '${AppConstants.baseUrl}${Jobs.image??""}',
                                    fit: BoxFit.cover,
                                    width: size * 0.14,
                                    height: size * 0.12,
                                    errorBuilder: (context, error, stackTrace) {
                                      // Show a placeholder on error
                                      return Image.asset(
                                          'assets/images/hospital.jpg',
                                          fit: BoxFit.cover,
                                          width: size * 0.14,
                                          height: size * 0.12);
                                    },
                                    // loadingBuilder: (context, child, loadingProgress) {
                                    //   if (loadingProgress == null) return child;
                                    //   return Center(
                                    //     child: CircularProgressIndicator(
                                    //       value: loadingProgress.expectedTotalBytes != null
                                    //           ? loadingProgress.cumulativeBytesLoaded / (loadingProgress.expectedTotalBytes ?? 1)
                                    //           : null,
                                    //     ),
                                    //   );
                                    // },
                                  ),
                                ),
                              ),

                              const SizedBox(width: 10,),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(Jobs.orgName.toString(),style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.bold,color: Colors.black),),
                                  Text(Jobs.jobType.toString(),style: TextStyle(fontSize: size*0.03,fontWeight: FontWeight.normal,color: Colors.grey),),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 15,),
                          Text(Jobs.jobTitle.toString(),softWrap:true,style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.bold,color: Colors.black),),
                          const SizedBox(height: 5),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.location_on_rounded, color: Colors.grey,size: size*0.04,),
                              const SizedBox(width: 5,),
                              Text("${Jobs.city.toString()}, ${Jobs.district.toString()} ,${Jobs.state.toString()}",softWrap:true,style: TextStyle(fontSize: size*0.03,fontWeight: FontWeight.normal,color: Colors.grey),),
                            ],
                          ),
                          Row(
                            children: [
                              Icon(Icons.currency_rupee_rounded, color: Colors.grey,size: size*0.04,),
                              Text(Jobs.salary.toString(),style: TextStyle(fontSize: size*0.03,fontWeight: FontWeight.normal,color: Colors.grey),),
                            ],
                          ),
                          Jobs.totalApplicants != 0 ?
                          Align(
                            alignment:Alignment.bottomRight,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(color: AppColors.primary,borderRadius: BorderRadius.circular(10)),
                                height: size*0.07,
                                width: size*0.3,
                                child: Center(child: Text('${Jobs.totalApplicants} Applied',softWrap:true,style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.normal,color: Colors.white),)),

                              ),
                            ),
                          ):
                          Align(
                            alignment: Alignment.topRight,
                            child: Text(
                                 'Be a early Applicant',softWrap:true,style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.normal,color: Colors.black54),),
                          )
                        ],
                      ),
                    ),
                ),
              ),
            );

                  }),
                ),
                  Text('Applied Jobs Lists' ,style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.normal,color: Colors.grey),),
                  const SizedBox(height: 10),

                  ListView.builder(
                      itemCount: jobController.jobSeekersAppliedLists.length,
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: ( BuildContext context,int index) {
                        final appliedJobs=jobController.jobSeekersAppliedLists[index];
                        return Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: GestureDetector(
                            onTap: (){
                              jobController.getJobsById(appliedJobs.jobId!, appliedJobs.isActive.toString(), context);
                              Get.toNamed('/jobViewProfilePage');                            },
                            child: Container(
                              height: size*0.5,
                              width: size,
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),color: Colors.white,),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Container(
                                    //   width: size * 0.12,
                                    //   height: size * 0.12,
                                    //   clipBehavior: Clip.hardEdge,
                                    //   decoration: BoxDecoration(
                                    //     borderRadius: BorderRadius.circular(10),
                                    //     color: Colors.white,
                                    //   ),
                                    //   child: Image.network(
                                    //     "${AppConstants.baseUrl}${appliedJobs.image ?? ""}",
                                    //     fit: BoxFit.cover,width: size * 0.22,
                                    //       height: size * 0.22,
                                    //
                                    //     errorBuilder: (context, error, stackTrace) {
                                    //       // Show a placeholder on error
                                    //       return Image.asset(
                                    //           'assets/images/hospital.jpg',
                                    //           fit: BoxFit.cover,
                                    //           width: size * 0.22,
                                    //           height: size * 0.22);
                                    //     },)
                                    // ),
                                    //
                                    const SizedBox(width: 10,),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(appliedJobs.orgName.toString()??"N/A",style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.bold,color: Colors.black),),
                                        Text(appliedJobs.jobType.toString()??"N/A",style: TextStyle(fontSize: size*0.03,fontWeight: FontWeight.normal,color: Colors.grey),),
                                      ],
                                    ),
                                    const SizedBox(height: 15,),
                                    Text(appliedJobs.jobTitle.toString()??"N/A",softWrap:true,style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.bold,color: Colors.black),),
                                    const SizedBox(height: 5),

                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Icon(Icons.location_on_rounded, color: Colors.grey,size: size*0.04,),
                                        const SizedBox(width: 5,),
                                        Text("${appliedJobs.city.toString()??"N/A"},${appliedJobs.district.toString()??"N/A"},${appliedJobs.state.toString()??"N/A"}",style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.normal,color: Colors.grey),),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Icon(Icons.currency_rupee_rounded, color: Colors.grey,size: size*0.04,),
                                        Text(appliedJobs.salary.toString()??"N/A",style: TextStyle(fontSize: size*0.03,fontWeight: FontWeight.normal,color: Colors.grey),),
                                      ],
                                    ),
                                    Align(
                                      alignment:Alignment.bottomRight,
                                      child: Padding(
                                        padding: const EdgeInsets.all(5.0),
                                        child:    Text('Applied On ${  DateFormat('MMM dd, yyyy').format(DateTime.parse(appliedJobs.createdDate.toString()))}',style: TextStyle(fontSize: size*0.025,fontWeight: FontWeight.normal,color: Colors.black54),),

                            ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );

                      }),
                ],
              ),
            ));
          }
        ),
        bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),

      );
  }
}
