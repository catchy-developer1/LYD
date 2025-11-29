import 'package:flutter/material.dart';
import 'package:locate_your_dentist/api/api.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common_bottom_navigation.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:locate_your_dentist/modules/dashboard/jobController.dart';
import 'package:locate_your_dentist/utills/constants.dart';
import 'package:get/get.dart';

  class JobSeekerFilter extends StatefulWidget {
  const JobSeekerFilter({super.key});
  @override
  State<JobSeekerFilter> createState() => _JobSeekerFilterState();
  }
  class _JobSeekerFilterState extends State<JobSeekerFilter> {
  final jobController=Get.put(JobController());
  final TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    double size=MediaQuery.of(context).size.width;
    backgroundColor: Colors.grey.shade100;
    return Scaffold(
      appBar: AppBar(title: Text('Filter Results',style: AppTextStyles.headline(context,color: AppColors.white),),
        backgroundColor: AppColors.primary,iconTheme: const IconThemeData(color: AppColors.white),
      ),
   body: GetBuilder<JobController>(
     builder: (controller) {
       return SingleChildScrollView(
       child: Padding(
         padding: const EdgeInsets.all(10.0),
         child: Column(
          children: [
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
                      jobController.getJobListJobSeekers(searchController.text.toString(),context);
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

            if(jobController.jobListJobSeekers.isEmpty)
              Center(child: Text('No Job found',style: AppTextStyles.caption(context),),),
            if(jobController.isLoading==true)
              const CircularProgressIndicator(color: AppColors.primary,),

            if(jobController.jobListJobSeekers.isNotEmpty)
            ListView.builder(
                itemCount: jobController.jobListJobSeekers.length,
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: ( BuildContext context,int index) {
                  final Jobs=jobController.jobListJobSeekers[index];
                  print('${AppConstants.baseUrl}${Jobs.image}');
                  return Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: GestureDetector(
                      onTap: (){
                        jobController.getJobsById(Jobs.jobId!, Jobs.isActive.toString(), context);
                        Get.toNamed('/jobViewProfilePage');
                      },
                      child: Container(
                        height: size*0.6,
                        width: size,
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
                              Align(
                                alignment:Alignment.bottomRight,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                    decoration: BoxDecoration(color: AppColors.primary,borderRadius: BorderRadius.circular(10)),
                                    height: size*0.07,
                                    width: size*0.3,
                                    child: Center(child: Text('30 Applied',style: TextStyle(fontSize: size*0.035,fontWeight: FontWeight.normal,color: Colors.white),)),

                                  ),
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
       ),
       );
     }
   ),
      bottomNavigationBar: CommonBottomNavigation(currentIndex: 0),
    );
  }
}
