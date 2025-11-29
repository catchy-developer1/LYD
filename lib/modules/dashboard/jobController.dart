import 'dart:convert';
import 'dart:ffi';
import 'package:get/get.dart';
import 'package:locate_your_dentist/api/api.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:locate_your_dentist/common_widgets/common-alertdialog.dart';
import 'package:locate_your_dentist/common_widgets/custom_toast.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:locate_your_dentist/model/job_model.dart';
import 'package:locate_your_dentist/model/webinar_model.dart';
import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';

class JobController extends GetxController{
  var isLoading = false;
  List<JobModel>_jobList=[];
  List<JobModel> get jobList=>_jobList;
  List<JobModel>_jobListJobSeekers=[];
  List<JobModel> get jobListJobSeekers=>_jobListJobSeekers;
   List<JobModel>_jobSeekersAppliedLists=[];
  List<JobModel> get jobSeekersAppliedLists=>_jobSeekersAppliedLists;
  List<WebinarModel>_webinarList=[];
  List<WebinarModel> get webinarList=>_webinarList;
  List<JobModel>_job=[];
  List<JobModel> get job=>_job;
  final Api api = Api();
  String? alert;
  final loginController=Get.put(LoginController());


  Future<void> getJobListAdmin( dynamic context) async {
    var connection = await Connectivity().checkConnectivity();
    if (connection == ConnectivityResult.none) {
      Get.snackbar("No Internet", "Please check your connection");
      return;
    }
    isLoading=true;
    try {
      print('hii');
      _jobList=[];
      final response = await api.getJobListAdmin();
      var data = jsonDecode(response.body);
      if ( data["status"].toString().toLowerCase() == "success") {
        List<dynamic> jobs = data["data"];

        _jobList = jobs.map((e) => JobModel.fromJson(e)).toList();
        // showCustomToast(context,  "Profile details fetched",);
      } else {
        showCustomToast(context,  "job  Failed, ${data["message"] ?? "error"}",);
        //Get.snackbar("Login Failed", data["message"] ?? "error");
      }
    } catch (error) {
      print('job list admin error $error');
    } finally {
      isLoading = false;
      update();
    }
  }
  Future<void> getJobListJobSeekers(String search, dynamic context) async {
    var connection = await Connectivity().checkConnectivity();
    if (connection == ConnectivityResult.none) {
      Get.snackbar("No Internet", "Please check your connection");
      return;
    }
    isLoading=true;
    try {
      print('hii');
      _jobListJobSeekers=[];
      final response = await api.getJobListJobSeekers( search);
      var data = jsonDecode(response.body);
      if ( data["status"].toString().toLowerCase() == "success") {
        List<dynamic> jobs = data["data"];
              _jobListJobSeekers = jobs.map((e) => JobModel.fromJson(e)).toList();
        print("Total job profiles: ${_jobListJobSeekers.length}");
      } else {
        showCustomToast(context, "Job failed: ${data["message"]}");
      }
    } catch (e) {
      print('jobseekerlist error $e');
    } finally {
      isLoading = false;
      update();
    }
  }
  Future<void> getJobSeekersAppliedLists(String jobSeekerId,dynamic context) async {
    var connection = await Connectivity().checkConnectivity();
    if (connection == ConnectivityResult.none) {
      Get.snackbar("No Internet", "Please check your connection");
      return;
    }
    isLoading=true;
    try {
      _jobSeekersAppliedLists=[];
      final response = await api.getJobSeekersAppliedLists( jobSeekerId);
      var data = jsonDecode(response.body);
      if ( data["status"].toString().toLowerCase() == "success") {
        List<dynamic> jobs = data["data"];
        _jobSeekersAppliedLists = jobs.map((e) => JobModel.fromJson(e)).toList();
      } else {
        showCustomToast(context, "view Jobs failed: ${data["message"]}");
      }
    } catch (e) {
      print('view Jobs  list error $e');
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> getWebinarListAdmin( dynamic context) async {
    var connection = await Connectivity().checkConnectivity();
    if (connection == ConnectivityResult.none) {
      Get.snackbar("No Internet", "Please check your connection");
      return;
    }
    isLoading=true;
    try {
      print('hii');
      _webinarList=[];
      final response = await api.getWebinarListAdmin();
      var data = jsonDecode(response.body);
      if ( data["status"] == "Success") {
        List<dynamic> jobs = data["data"];

        _webinarList = jobs.map((e) => WebinarModel.fromJson(e)).toList();
        print('Total job profiles: ${_webinarList.length}');
        // showCustomToast(context,  "Profile details fetched",);
      } else {
        showCustomToast(context,  "job  Failed, ${data["message"] ?? "error"}",);
        //Get.snackbar("Login Failed", data["message"] ?? "error");
      }
    } catch (error) {
      print('webinar list admin error $error');
    } finally {
      isLoading = false;
      update();
    }
  }
  Future<void> applyJobsJobSeekers( String jobId,String jobSeekersId,String userType,dynamic context) async {
    var connection = await Connectivity().checkConnectivity();
    if (connection == ConnectivityResult.none) {
      Get.snackbar("No Internet", "Please check your connection");
      return;
    }
    isLoading=true;
    try {
      print('hii');
      final response = await api.applyJobsJobseekers(jobId,jobSeekersId,userType);
      var data = jsonDecode(response.body);
      if ( data["status"].toString().toLowerCase() == "success") {
        bool alert = data['alert'] == true;
       update();
       alert ? showSuccessDialog(context, title:"Success",message :"Applied Job Successfully", onOkPressed: () {
        }):
        showCustomToast(context,  "Already applied for this Job",backgroundColor: AppColors.white);
        showCustomToast(context,  "Already applied for this Job",backgroundColor: AppColors.white);
      } else {
        showCustomToast(context,  "job application Failed, ${data["message"] ?? "error"}",);
      }
    } catch (error) {
      print('job application error $error');
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> postJobsAdmin(String jobId,String jobType,String userId,String userType,String orgName, String jobTitle,String jobDescription,String salary,String qualification,String experience,String state,String district,String city,dynamic context) async {
    var connection = await Connectivity().checkConnectivity();
    if (connection == ConnectivityResult.none) {
      Get.snackbar("No Internet", "Please check your connection");
      return;
    }
    isLoading=true;
    try {
      final response = await api.postJobsAdmin( jobId, jobType, userId, userType, orgName,  jobTitle, jobDescription, salary, qualification, experience, state, district, city);
      var data = jsonDecode(response.body);
      if ( data["status"].toString().toLowerCase() == "success") {
         showSuccessDialog(context, title:"Success",message :"Posted Job Successfully", onOkPressed: () {
        });
         loginController.selectedJobType==null;
    loginController.typeNameController.clear();
    loginController.jobTitleController.clear();
    loginController.jobDescController.clear();
    loginController.selectedSalary==null;
    loginController.qualificationJobController.clear();
    loginController.selectedExperience==null;
    loginController.stateController.clear();
    loginController.districtController.clear();
    loginController.cityController.clear();
      } else {
        showCustomToast(context,  "Job post Failed, ${data["message"] ?? "error"}",);
      }
    } catch (error) {
      print('job application error $error');
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> postWebinarAdmin(String webinarId, String userId,String userType,String orgName,String webinarTitle,String webinarDescription,String webinarLink,String webinarDate,String startTime,String endTime,String state,String district,String city,dynamic context) async {
    var connection = await Connectivity().checkConnectivity();
    if (connection == ConnectivityResult.none) {
      Get.snackbar("No Internet", "Please check your connection");
      return;
    }
    isLoading=true;
    try {
      final response = await api.postWebinarAdmin( webinarId, userId, userType, orgName,  webinarTitle, webinarDescription,webinarLink, webinarDate, startTime, endTime,state,district,city);
      var data = jsonDecode(response.body);
      if ( data["status"].toString().toLowerCase() == "success") {
        showSuccessDialog(context, title:"Success",message :"Posted Webinar Successfully", onOkPressed: () {
        });
        loginController.selectedJobType==null;
        loginController.typeNameController.clear();
        loginController.jobTitleController.clear();
        loginController.jobDescController.clear();
        loginController.selectedSalary==null;
        loginController.qualificationJobController.clear();
        loginController.selectedExperience==null;
        loginController.stateController.clear();
        loginController.districtController.clear();
        loginController.cityController.clear();
      } else {
        showCustomToast(context,  "Job post Failed, ${data["message"] ?? "error"}",);
      }
    } catch (error) {
      print('job application error $error');
    } finally {
      isLoading = false;
      update();
    }
  }
  // Future<void> getJobsById( String jobId,String isActive,dynamic context) async {
  //   var connection = await Connectivity().checkConnectivity();
  //   if (connection == ConnectivityResult.none) {
  //     Get.snackbar("No Internet", "Please check your connection");
  //     return;
  //   }
  //   isLoading=true;
  //   try {
  //     print('hii');
  //     _job=[];
  //     final response = await api.getJobByJobId(jobId,isActive);
  //     var data = jsonDecode(response.body);
  //     if ( data["status"].toString().toLowerCase() == "success") {
  //       //List<dynamic> jobs = data["data"];
  //
  //       _job = (data["data"] as List)
  //           .map((job) => JobModel.fromJson(job))
  //           .toList();
  //
  //       print("Total job profiles: ${_job.length}");
  //
  //       // showCustomToast(context,  "Profile details fetched",);
  //     } else {
  //       showCustomToast(context,  "job not found error, ${data["message"] ?? "error"}",);
  //       //Get.snackbar("Login Failed", data["message"] ?? "error");
  //     }
  //   } catch (error) {
  //     Get.snackbar("Error", "Something went wrong $error");
  //   } finally {
  //     isLoading = false;
  //     update();
  //   }
  // }
  Future<void> getJobsById(String jobId, String isActive, context) async {
    var connection = await Connectivity().checkConnectivity();
    if (connection == ConnectivityResult.none) {
      Get.snackbar("No Internet", "Please check your connection");
      return;
    }

    isLoading = true;

    try {
      print('API request for jobId: $jobId');
      _job = [];

      final response = await api.getJobByJobId(jobId, isActive);
      var data = jsonDecode(response.body);
      print("API Response: $data");
      if (data["status"].toString().toLowerCase() == "success") {
        List<dynamic> list = data["data"];
        if (list.isEmpty) {
          print(" No job found — list is empty");
          _job = [];
          update();
          return;
        }
        _job = list.map((job) => JobModel.fromJson(job)).toList();
        print("Total job profiles: ${_job.length}");
      } else {
        showCustomToast(
          context,
          "Job not found error: ${data["message"] ?? "error"}",
        );
      }

    } catch (e) {
      print('job by id  error $e');
    } finally {
      isLoading = false;
      update();
    }
  }

}