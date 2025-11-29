import 'package:flutter/material.dart';
import 'package:locate_your_dentist/api/api.dart';
import 'package:locate_your_dentist/common_widgets/common_bottom_navigation.dart';
import 'package:locate_your_dentist/common_widgets/common_textfield.dart';
import 'package:locate_your_dentist/common_widgets/common_textstyles.dart';
import 'package:locate_your_dentist/common_widgets/custom_toast.dart';
import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';
import 'package:locate_your_dentist/modules/dashboard/jobController.dart';

import '../../common_widgets/color_code.dart';
import 'package:get/get.dart';

class CreateJobPost extends StatefulWidget {
  const CreateJobPost({super.key});

  @override
  State<CreateJobPost> createState() => _CreateJobPostState();
}
class _CreateJobPostState extends State<CreateJobPost> {
  final loginController=Get.put(LoginController());
  final jobController=Get.put(JobController());
  final _formKeyCreateJob = GlobalKey<FormState>();
  final _formKeyCreateWebinar = GlobalKey<FormState>();
  String selectedString="Job";
String? startTime;
String? endTime;
  @override
  void initState() {
    super.initState();
    //selectedString="Job";
    loginController.getProfileByUserId(Api.userInfo.read('userId')??"", context);
  }
  Widget build(BuildContext context) {
    double size=MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(title: Text('Add/Edit Jobs Webinars',style: AppTextStyles.subtitle(context,color: AppColors.white),),
        backgroundColor: AppColors.primary,iconTheme: const IconThemeData(color: AppColors.white),
      ),
      body: GetBuilder<LoginController>(
        builder: (controller) {
          return SingleChildScrollView(
            child: Form(
              key: _formKeyCreateJob,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Column(
                  children: [
                    SizedBox(height: size*0.03,),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Radio(
                      value: "Job",
                      groupValue: selectedString,
                      activeColor: AppColors.primary,
                      fillColor: MaterialStateProperty.all(AppColors.primary),
                      onChanged: (value) {
                        setState(() {
                          selectedString = value.toString();
                        });
                      },
                    ),
                    Text("Create Job",style: AppTextStyles.caption(context,color: AppColors.black),),

                    Radio(
                      value: "Webinar",
                      groupValue: selectedString,
                      activeColor: AppColors.black,
                      fillColor: MaterialStateProperty.all(AppColors.primary),
                      onChanged: (value) {
                        setState(() {
                          selectedString = value.toString();
                        });
                      },
                    ),
                    Text("Create Webinar",style: AppTextStyles.caption(context,color: AppColors.black),),
                  ],
                ),
                    if(selectedString=="Job")
                    Form(
                      key: _formKeyCreateWebinar,
                      child: Column(
                        children: [
                          SizedBox(height: size*0.03,),

                          Text('Post New Job',style: AppTextStyles.subtitle(context,color: AppColors.black),),
                          SizedBox(height: size*0.03,),
                          CustomTextField(
                            hint: "Job Title",
                            icon: Icons.title,
                            controller: loginController.jobTitleController,
                            fillColor: AppColors.white,
                            borderColor: AppColors.grey,
                          ),
                          SizedBox(height: size*0.03,),
                          CustomTextField(
                            hint: "Job Description",
                            icon: Icons.text_fields,
                            controller: loginController.jobDescController,
                             fillColor: AppColors.white,
                            borderColor: AppColors.grey,
                          ),
                          SizedBox(height: size * 0.03),
                          CustomDropdownField(
                            hint: "Select JobType",
                            //icon: Icons.timelapse,
                            fillColor: AppColors.white,borderColor: AppColors.grey,
                            items: const ["Full Time", "Part Time", "Remote"],
                            //selectedValue: loginController.selectedJobType,
                            selectedValue: (["Full Time", "Part Time", "Remote"].contains(loginController.selectedJobType))
                                ? loginController.selectedJobType
                                : null,
                            onChanged: (value) {
                              setState(() {
                                loginController.selectedJobType = value;
                              });
                            },
                          ),
                          SizedBox(height: size * 0.01),
                          CustomDropdownField(
                            hint: "Select Salary",
                            //icon: Icons.monetization_on,
                            fillColor: AppColors.white,borderColor: AppColors.grey,
                            items: const [
                              "0 - 10,000",
                              "10,001 - 20,000",
                              "20,001 - 30,000",
                              "30,001 - 40,000",
                              "40,001 - 50,000",
                              "50,001 - 75,000",
                              "75,001 - 1,00,000",
                              "Above 1,00,000",
                            ],
                            selectedValue: ([
                              "0 - 10,000",
                              "10,001 - 20,000",
                              "20,001 - 30,000",
                              "30,001 - 40,000",
                              "40,001 - 50,000",
                              "50,001 - 75,000",
                              "75,001 - 1,00,000",
                              "Above 1,00,000",
                            ].contains(loginController.selectedSalary))
                                ? loginController.selectedSalary
                                : null,
                            onChanged: (value) {
                              setState(() {
                                loginController.selectedSalary = value;
                              });
                            },
                          ),

                          SizedBox(height: size * 0.01),
                          CustomTextField(
                            hint: "Qualification",
                            icon: Icons.person,
                            controller: loginController.qualificationJobController,
                            fillColor: AppColors.white,borderColor: AppColors.grey,
                          ),
                          SizedBox(height: size * 0.04),
                          CustomDropdownField(
                            hint: "Select Experience",
                           // icon: Icons.place,
                            fillColor: AppColors.white,borderColor: AppColors.grey,
                            items: const ["Fresher", "1 Year", "2 Years","3 Years","4 Years","5 Years","5 - 8 Years","8 -10 Years","Above 10 Years",],
                            selectedValue: ([
                              "Fresher",
                              "1 Year",
                              "2 Years",
                              "3 Years",
                              "4 Years",
                              "5 Years",
                              "5 - 8 Years",
                              "8 -10 Years",
                              "Above 10 Years",
                            ].contains(loginController.selectedExperience))
                                ? loginController.selectedExperience
                                : null,                      onChanged: (value) {
                              setState(() {
                                loginController.selectedExperience = value;
                              });
                            },
                          ),
                          SizedBox(height: size * 0.06),

                          SizedBox(
                            width: size*0.6,
                            height: size*0.12,
                            child: ElevatedButton(
                              onPressed: () async {
                                if (_formKeyCreateJob.currentState!.validate()) {

                                  print("selectedJobType= ${loginController.selectedJobType}");
                                  print("jobTitleController = ${loginController.jobTitleController.text}");
                                  print("jobDescController = ${loginController.jobDescController.text}");
                                  print("selectedSalary = ${loginController.selectedSalary}");
                                  print("STATE = ${loginController.stateController.text}");
                                  print("DISTRICT = ${loginController.districtController.text}");
                                  print("CITY = ${loginController.cityController.text}");
                                  print("qualificationJobController = ${loginController.qualificationJobController.text}");
                                  print("selectedExperience = ${loginController.selectedExperience.toString()}");
                                  print("name = ${loginController.typeNameController.text.toString()}");
                                  print("CERTIFICATES = ${loginController.certificates}");

                                 // String userId,String userType,
                                  await jobController.postJobsAdmin(
                                     "0",
                                      loginController.selectedJobType.toString(),
                                      loginController.selectUserId!,
                                      loginController.selectedUserType!,
                                      loginController.typeNameController.text.toString(),
                                      loginController.jobTitleController.text.toString(),
                                      loginController.jobDescController.text.toString(),
                                      loginController.selectedSalary.toString(),
                                      loginController.qualificationJobController.text.toString(),
                                      loginController.selectedExperience.toString(),
                                     loginController.stateController.text.toString(),
                                      loginController.districtController.text.toString(),
                                     loginController.cityController.text.toString(),context
                                  );

                                }
                              },
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                backgroundColor: AppColors.primary,
                              ),
                              child: Text(
                                "Create Job",
                                style: AppTextStyles.body(context, color: AppColors.white,fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],

                      ),
                    ),

                    if(selectedString=="Webinar")
                      Form(
                        key: _formKeyCreateWebinar,
                        child: Column(
                          children: [
                            SizedBox(height: size*0.03,),

                            Text('Post New Webinar',style: AppTextStyles.subtitle(context,color: AppColors.black),),
                            SizedBox(height: size*0.03,),
                            CustomTextField(
                              hint: "Webinar Title",
                              icon: Icons.title,
                              controller: loginController.webinarTitleJobController,
                              fillColor: AppColors.white,
                              borderColor: AppColors.grey,
                            ),
                            SizedBox(height: size*0.03,),
                            CustomTextField(
                              hint: "Webinar Description",
                              icon: Icons.text_fields,
                              controller: loginController.webinarDescriptionJobController,
                              fillColor: AppColors.white,
                              borderColor: AppColors.grey,
                            ),
                            SizedBox(height: size * 0.03),
                            CustomTextField(
                              hint: "Webinar Date",
                              controller: loginController.webinarDateController,  fillColor: AppColors.white,
                              borderColor: AppColors.grey,
                              readOnly: true,
                              onTap: () async {
                                DateTime? pickedDate = await showDatePicker(
                                  context: context,
                                  initialDate:DateTime.now(),
                                  firstDate: DateTime(1900),
                                  lastDate:  DateTime(2050),
                                );

                                if (pickedDate != null) {
                                  loginController.webinarDateController.text =
                                  "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                                }
                              },
                            ),
                            SizedBox(height: size * 0.03),

                            CustomTextField(
                              hint: "Webinar Link",
                              icon: Icons.person,
                              controller: loginController.webinarLinkController,
                              fillColor: AppColors.white,borderColor: AppColors.grey,
                            ),
                            SizedBox(height: size * 0.03),
                            Align(
                                alignment: Alignment.topLeft,
                                child: Text('Start Time',style: AppTextStyles.caption
                                  (context,color: AppColors.black,fontWeight: FontWeight.bold),)),
                            SizedBox(height: size * 0.02),

                            Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                            SizedBox(
                              width: size*0.3,
                              child: CustomDropdownField(
                                hint: "Start Hour",
                               // icon: Icons.place,
                                fillColor: AppColors.white,borderColor: AppColors.grey,
                                items: const ["1","2","3","4","5","6","7","8","9","10","11","12"],
                                selectedValue: (
                                    ["1","2","3","4","5","6","7","8","9","10","11","12"].
                                    contains(loginController.startHour))
                                    ? loginController.startHour
                                    : null,
                                onChanged: (value) {
                                setState(() {
                                  loginController.startHour = value;
                                });
                              },
                              ),
                            ),
                                  SizedBox(
                              width: size*0.3,
                              child: CustomDropdownField(
                                hint: "Start Minutes",
                                fillColor: AppColors.white,borderColor: AppColors.grey,
                                items: const ["00","05","10","15","20","25","30","35","40","45","50","55"],
                                selectedValue: (
                                    ["00","05","10","15","20","25","30","35","40","45","50","55"].
                                    contains(loginController.startMinutes))
                                    ? loginController.startMinutes
                                    : null,
                                onChanged: (value) {
                                  setState(() {
                                    loginController.startMinutes = value;
                                  });
                                },
                              ),
                            ),
                                  SizedBox(
                                    width: size*0.3,
                                    child: CustomDropdownField(
                                      hint: "AM/PM",
                                      // icon: Icons.place,
                                      fillColor: AppColors.white,borderColor: AppColors.grey,
                                      items: const ["am","pm"],
                                      selectedValue: (
                                          ["am","pm"].
                                          contains(loginController.startPeriod))
                                          ? loginController.startPeriod
                                          : null,
                                      onChanged: (value) {
                                        setState(() {
                                          loginController.startPeriod = value;
                                        });
                                      },
                                    ),
                                  ),
                            ]),
                            SizedBox(height: size * 0.01),
                            Align(
                                alignment: Alignment.topLeft,
                                child: Text('End Time',style: AppTextStyles.caption(context,color: AppColors.black,fontWeight: FontWeight.bold),)),
                            SizedBox(height: size * 0.02),

                            Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: size*0.3,
                                    child: CustomDropdownField(
                                      hint: "End Hour",
                                     // icon: Icons.timelapse,
                                      fillColor: AppColors.white,borderColor: AppColors.grey,
                                      items: const ["1","2","3","4","5","6","7","8","9","10","11","12"],
                                      selectedValue: (
                                          ["1","2","3","4","5","6","7","8","9","10","11","12"].
                                          contains(loginController.endHour))
                                          ? loginController.endHour
                                          : null,
                                      onChanged: (value) {
                                        setState(() {
                                          loginController.endHour = value;
                                        });
                                      },
                                    ),
                                  ),
                                  SizedBox(
                                    width: size*0.3,
                                    child: CustomDropdownField(
                                      hint: "End Minutes",
                                      //icon: Icons.place,
                                      fillColor: AppColors.white,borderColor: AppColors.grey,
                                      items: const ["00","05","10","15","20","25","30","35","40","45","50","55"],
                                      selectedValue: (
                                          ["00","05","10","15","20","25","30","35","40","45","50","55"].
                                          contains(loginController.endMinutes))
                                          ? loginController.endMinutes
                                          : null,
                                      onChanged: (value) {
                                        setState(() {
                                          loginController.endMinutes = value;
                                        });
                                      },
                                    ),
                                  ),
                                  SizedBox(
                                    width: size*0.3,
                                    child: CustomDropdownField(
                                      hint: "AM/PM",
                                      // icon: Icons.place,
                                      fillColor: AppColors.white,borderColor: AppColors.grey,
                                      items: const ["am","pm"],
                                      selectedValue: (
                                          ["am","pm"].
                                          contains(loginController.endPeriod))
                                          ? loginController.endPeriod
                                          : null,
                                      onChanged: (value) {
                                        setState(() {
                                          loginController.endPeriod = value;
                                        });
                                      },
                                    ),
                                  ),
                                ]),


                            SizedBox(height: size * 0.06),

                            SizedBox(
                              width: size*0.6,
                              height: size*0.12,
                              child: ElevatedButton(
                                onPressed: () async {
                                  if (_formKeyCreateWebinar.currentState!.validate()) {
                                    if ((loginController.startHour != null && loginController.startHour!.isNotEmpty) &&
                                        (loginController.startMinutes != null && loginController.startMinutes!.isNotEmpty) &&
                                        (loginController.startPeriod != null && loginController.startPeriod!.isNotEmpty)) {
                                      startTime="${loginController.startHour}${loginController.startMinutes}${loginController.startPeriod}";
                                    } else {
                                      startTime = null;
                                      showCustomToast(context,  "Please Choose Start Time",);
                                      return;

                                    }

                                    if ((loginController.endHour != null && loginController.endHour!.isNotEmpty) &&
                                        (loginController.endMinutes != null && loginController.endMinutes!.isNotEmpty) &&
                                        (loginController.endPeriod != null && loginController.endPeriod!.isNotEmpty)) {
                                      endTime="${loginController.endHour}${loginController.endMinutes}${loginController.endMinutes}";
                                    } else {
                                      endTime = null;
                                      showCustomToast(context,  "Please Choose End Time",);
                                      return;
                                    }
                                    await jobController.postWebinarAdmin(
                                        "0",loginController.selectUserId!,
                                        loginController.selectedUserType!,
                                        loginController.typeNameController.text.toString(),
                                        loginController.webinarTitleJobController.toString(),
                                        loginController.webinarDescriptionJobController.text.toString(),
                                        loginController.webinarLinkController.text.toString(),
                                        loginController.webinarDateController.text.toString(),
                                        startTime.toString(),
                                        endTime.toString(),
                                        loginController.stateController.text.toString(),
                                        loginController.districtController.text.toString(),
                                        loginController.cityController.text.toString(),context
                                    );

                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  backgroundColor: AppColors.primary,
                                ),
                                child: Text(
                                  "Create Webinar",
                                  style: AppTextStyles.body(context, color: AppColors.white,fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          ],

                        ),
                      ),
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
