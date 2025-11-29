import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:locate_your_dentist/api/api.dart';
import 'package:locate_your_dentist/common_widgets/common-alertdialog.dart';
import 'package:locate_your_dentist/model/profile_model.dart';
import 'package:locate_your_dentist/utills/constants.dart';

import '../../../common_widgets/color_code.dart';
import '../../../common_widgets/common_widget_all.dart';
import '../../../common_widgets/custom_toast.dart';


class AppImage {
  final String? url;
  final File? file;

  AppImage({this.url, this.file});
}
class ExperienceFieldModel {
  TextEditingController companyName;
  TextEditingController experience;
  TextEditingController jobDescription;

  ExperienceFieldModel({
    TextEditingController? companyName,
    TextEditingController? experience,
    TextEditingController? jobDescription,
  })  : companyName = companyName ?? TextEditingController(),
        experience = experience ?? TextEditingController(),
        jobDescription = jobDescription ?? TextEditingController();

  // Factory constructor to create from JSON
  factory ExperienceFieldModel.fromJson(Map<String, dynamic> json) {
    return ExperienceFieldModel(
      companyName: TextEditingController(text: json['companyName'] ?? ""),
      experience: TextEditingController(text: json['experience'] ?? ""),
      jobDescription: TextEditingController(text: json['jobDescription'] ?? ""),
    );
  }

  // Optional: convert back to JSON if needed
  Map<String, dynamic> toJson() {
    return {
      "companyName": companyName.text,
      "experience": experience.text,
      "jobDescription": jobDescription.text,
    };
  }
}


class LoginController extends GetxController {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController districtController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();
  final TextEditingController clinicNameController= TextEditingController();
  final TextEditingController descriptionController= TextEditingController();
  final TextEditingController servicesOfferedController= TextEditingController();
  final TextEditingController locationController= TextEditingController();
  final TextEditingController websiteController= TextEditingController();
  final TextEditingController jobTitleController= TextEditingController();
  final TextEditingController jobDescController= TextEditingController();
  final TextEditingController qualificationJobController= TextEditingController();
  final TextEditingController webinarLinkController= TextEditingController();
  final TextEditingController webinarTitleJobController= TextEditingController();
  final TextEditingController webinarDescriptionJobController= TextEditingController();
  final TextEditingController webinarDateController= TextEditingController();


  // final TextEditingController labNameController = TextEditingController();
  final TextEditingController typeNameController = TextEditingController();
  //final TextEditingController collegeNameController = TextEditingController();

  TextEditingController ugCollege = TextEditingController();
  TextEditingController ugDegree = TextEditingController();
  TextEditingController ugPercentage = TextEditingController();

  // PG
  TextEditingController pgCollege = TextEditingController();
  TextEditingController pgDegree = TextEditingController();
  TextEditingController pgPercentage = TextEditingController();

  List<ExperienceFieldModel> experienceList = <ExperienceFieldModel>[];
  void addExperienceField() {
    experienceList.add(ExperienceFieldModel(
      companyName: TextEditingController(),
      experience: TextEditingController(),
      jobDescription: TextEditingController(),
    ));
  }

  void removeExperienceField(int index) {
    experienceList.removeAt(index);
  }
  String?selectedState;
  String?selectedDistrict;
  String?searchText;
  String?selectedArea;
  var isLoading = false;
  List<File> images = [];
  List<String> imagesPaths = [];
  List<String> certificatePaths = [];
  List<File> certificates = [];
  List<ProfileModel>_profileList=[];
  List<ProfileModel> get profileList=>_profileList;
   List<ProfileModel> _userData=[];
  List<ProfileModel>get userData=>_userData;
  String?selectedUserType;
  String? selectedPlace;
  String? selectedJobType;
  String? selectedSalary;
  String? selectedExperience;
  String? startHour;
  String? startMinutes;
  String? startPeriod;
  String? endPeriod;
  String? endHour;
  String? endMinutes;
  String? selectedMartialStatus;
  final Api api = Api();
  String ? selectUserId;
  List<AppImage> editImages = [];
  List<AppImage> editCertificates = [];


  Future<void> login(String email,String password,String platform,context) async {
    var connection = await Connectivity().checkConnectivity();
    if (connection == ConnectivityResult.none) {
      Get.snackbar("No Internet", "Please check your connection");
      return;
    }
    isLoading=true;
    try {
      print('$email pas$password');
      final response = await api.loginUser(email, password);
      var data = jsonDecode(response.body);
      if (data["status"] == "success") {
        print("Login Success");
        final user = (data["data"] ?? {}) as Map<String, dynamic>;
        Api.userInfo.write("token", data["authToken"] ?? "");

        Api.userInfo.write("userType", user["userType"]?.toString() ?? "");
        Api.userInfo.write("userId", user["userId"]?.toString() ?? "");

        String userType = Api.userInfo.read("userType") ?? "";

        if (user["image"] is List && (user["image"] as List).isNotEmpty) {
          Api.userInfo.write("profileImage", user["image"][0].toString());
        } else {
          Api.userInfo.write("profileImage", "");
        }
        Api.userInfo.write("mobileNumber", user["mobileNumber"]?.toString() ?? "");

        final address = (user["address"] ?? {}) as Map<String, dynamic>;
        String state = address["state"]?.toString() ?? "";
        Api.userInfo.write("state", state);

        final details = (user["details"] ?? {}) as Map<String, dynamic>;
        String name = details["name"]?.toString() ?? "";
        Api.userInfo.write("name", name);

        print("STATE: $state");
        print("NAME: $name");
        print(Api.userInfo.read("profileImage"));

        showCustomToast(context, "Login successful",
            backgroundColor: AppColors.secondary);

        platform != "Web"
            ? Get.offAllNamed("/${pageUserType(userType)}")
            : print("platform $platform");
      }
      else {
        showCustomToast(context,  "Login Failed, ${data["message"] ?? "error"}",);
        //Get.snackbar("Login Failed", data["message"] ?? "error");
      }
    } catch (error) {
      showCustomToast(context,  "error ${error}",backgroundColor: AppColors.secondary);
      print('login error${error}');
    } finally {
      isLoading = false;
      update();
    }
  }
  Future<void> getProfileDetails(String? userType,
      String? state,
      String? district,
      String? city,String? searchText, dynamic context) async {
    var connection = await Connectivity().checkConnectivity();
    if (connection == ConnectivityResult.none) {
      Get.snackbar("No Internet", "Please check your connection");
      return;
    }
    isLoading=true;
    try {
      _profileList=[];
      final response = await api.getUserDetails(userType: userType,state:state,district:district,city:city,searchText:searchText);
      var data = jsonDecode(response.body);
      if ( data["status"] == "Success") {
        List<dynamic> users = data["data"];
         String excludedUserId = Api.userInfo.read('userId')??"";

        _profileList = users
            .where((e) => e["userId"] != excludedUserId)
            .map((e) => ProfileModel.fromJson(e))
            .toList();
        print('Total profiles: ${_profileList.length}');
      } else {
        showCustomToast(context,  "Profile Failed, ${data["message"] ?? "error"}",);
      }
    } catch (error) {
      print('get profile error ${error}');
    } finally {
      isLoading = false;
      update();
    }
  }
  // Future<void> getProfileByUserId(String userId,
  //     dynamic context) async {
  //   var connection = await Connectivity().checkConnectivity();
  //   if (connection == ConnectivityResult.none) {
  //     Get.snackbar("No Internet", "Please check your connection");
  //     return;
  //   }
  //   isLoading=true;
  //   try {
  //     _userData=[];
  //     final response = await api.getProfileByUserId(userId);
  //     var data = jsonDecode(response.body);
  //     if (data["status"] == "Success") {
  //       final Map<String, dynamic> userDataMap = Map<String, dynamic>.from(data["data"]);
  //       String excludedUserId = Api.userInfo.read('userId');
  //       final user = ProfileModel.fromJson(userDataMap);
  //       _userData = [];
  //       if(userDataMap.length>1) {
  //         if (user.userId != excludedUserId) {
  //           _userData.add(user);
  //         }
  //       }
  //       else{
  //         _userData.add(user);
  //       }
  //       fullNameController.text=_userData.first.name??"";
  //       selectUserId=_userData.first.userId??"";
  //       selectedUserType=_userData.first.userType??"";
  //       fullNameController.text=_userData.first.details["name"]??"";
  //       emailController.text=_userData.first.email??"";
  //       mobileController.text=_userData.first.mobileNumber.toString();
  //       descriptionController.text=_userData.first.details["description"]??"";
  //       servicesOfferedController.text=_userData.first.details["services"]??"";
  //       websiteController.text=_userData.first.details["website"]??"";
  //       stateController.text=_userData.first.address["state"]??"";
  //       districtController.text=_userData.first.address["district"]??"";
  //       cityController.text=_userData.first.address["city"]??"";
  //       pinCodeController.text=_userData.first.address["pincode"]??"";
  //       websiteController.text=_userData.first.details["website"]??"";
  //       locationController.text=_userData.first.location??"";
  //       addressController.text=_userData.first.address['address']??"";
  //       typeNameController.text=_userData.first.details['name'];
  //
  //       List<String> imagePaths = _userData.first.images.cast<String>();
  //       List<String> certificatePath = _userData.first.certificates.cast<String>();
  //       editImages = imagePaths
  //           .map((u) => AppImage(url: AppConstants.baseUrl + u.replaceAll("\\", "/")))
  //           .toList();
  //       for (var path in imagePaths) {
  //         String finalUrl =  path.replaceAll("\\", "/");
  //         imagesPaths.add(finalUrl);
  //       }
  //       editCertificates = certificatePath
  //           .map((u) => AppImage(url: AppConstants.baseUrl + u.replaceAll("\\", "/")))
  //           .toList();
  //       for (var path in certificatePath) {
  //         String finalUrl =  path.replaceAll("\\", "/");
  //         certificatePaths.add(finalUrl);
  //       }
  //      // print('Total profiles: ${_userData.length}');
  //       print('First profile name: ${_userData[0].name}');
  //       // showCustomToast(context,  "Profile details fetched",);
  //     } else {
  //       showCustomToast(context,  "Profile Failed, ${data["message"] ?? "error"}",);
  //     }
  //   } catch (error) {
  //     print('get profile error ${error}');
  //   } finally {
  //     isLoading = false;
  //     update();
  //   }
  // }

  Future<void> getProfileByUserId(String userId, dynamic context) async {
    var connection = await Connectivity().checkConnectivity();
    if (connection == ConnectivityResult.none) {
      Get.snackbar("No Internet", "Please check your connection");
      return;
    }
    try {
      isLoading = true;
      final response = await api.getProfileByUserId(userId);
      var data = jsonDecode(response.body);
      if (data["status"] == "Success") {
        final user = ProfileModel.fromJson(data["data"]);
        _userData = [user];
        fullNameController.text = user.name ?? "";
        emailController.text = user.email;
        print(user.name);
        mobileController.text = user.mobileNumber;
        dobController.text=user.dob??"";
        selectedMartialStatus=user.martialStatus??"";
        selectUserId=user.userId??"";
        selectedUserType=user.userType??"";

        descriptionController.text = user.details["description"] ?? "";
        print("namw${user.details["name"] ?? ""}");
        servicesOfferedController.text = user.details["services"] ?? "";
        websiteController.text = user.details["website"] ?? "";
        typeNameController.text = user.details["name"] ?? "";
        stateController.text = user.address["state"] ?? "";
        districtController.text = user.address["district"] ?? "";
        cityController.text = user.address["city"] ?? "";
        pinCodeController.text = user.address["pincode"] ?? "";
        addressController.text = user.address["address"] ?? "";

        final college = user.details["collegeDetails"] ?? {};
        final ug = college["ugDegree"] ?? {};
        final pg = college["pgDegree"] ?? {};

        ugCollege.text = ug["name"] ?? "";
        ugDegree.text = ug["degree"] ?? "";
        ugPercentage.text = ug["percentage"] ?? "";

        pgCollege.text = pg["name"] ?? "";
        pgDegree.text = pg["degree"] ?? "";
        pgPercentage.text = pg["percentage"] ?? "";

        experienceList.clear();
        for (var e in user.experienceDetails) {
          experienceList.add(
            ExperienceFieldModel(
              companyName: TextEditingController(text: e.companyName.text),
              experience: TextEditingController(text: e.experience.text),
              jobDescription:
              TextEditingController(text: e.jobDescription.text),
            ),
          );
        }

        editImages = user.images
            .map((u) =>
            AppImage(url: AppConstants.baseUrl + u.replaceAll("\\", "/")))
            .toList();
    print("dd${editImages}");
        editCertificates = user.certificates
            .map((u) =>
            AppImage(url: AppConstants.baseUrl + u.replaceAll("\\", "/")))
            .toList();

        print("Profile Loaded: ${user.name}");
      } else {
        showCustomToast(context, "Profile Failed: ${data["message"]}");
      }
    } catch (error) {
      print("get profile error: $error");
    } finally {
      isLoading = false;
      update();
      print('loading$isLoading');
    }
  }

  Future<void> registerUser({
    required String userId,
    required String userType,
    required String fullName,
    required String martialStatus,
    required String dob,
    required String mobile,
    required String email,
    required String address,
     String? confirmPassword,
    required String taluk,
    required String district,
    required String city,
    required String pinCode,
    String? typeName,
    List<File>? image,
    List<File>? certificate,   Map<String, dynamic>? details,
    required BuildContext context,
    String? description,
    String? services,
    String? location,String? website,
  }) async {
    var connection = await Connectivity().checkConnectivity();
    if (connection == ConnectivityResult.none) {
      showCustomToast(context,  "No Internet.Please check your connection",);
      // Get.snackbar("No Internet", "Please check your connection");
      return;
    }
    isLoading=true;
    try {
      //print('$email pas$password');
      final response = await api.registerUser( userId, userType,fullName,martialStatus,dob, mobile, email, address, confirmPassword,
           taluk, district, city, pinCode, typeName, image,certificate,details,description,services, location,website);
      var data = jsonDecode(response.body);
      if ( data["status"] == "success") {
        //String token = data["authToken"];
       // Api.userInfo.write("token", token);
      (userId=="0")?  showCustomToast(context,  "Registered successfully"):
      showSuccessDialog(context, title:"Success",message :"User updated successfully!", onOkPressed: () {
        // Optional: Navigate to another page
        Navigator.pushReplacementNamed(context, "/home");
      });;
         fullNameController.clear();
         mobileController.clear();
         addressController.clear();
         confirmPasswordController;
         stateController.clear();
         districtController.clear();
         cityController.clear();
         pinCodeController.clear();
         typeNameController.clear();
         locationController.clear();
         servicesOfferedController.clear();
         emailController.clear();
         websiteController.clear();
         descriptionController.clear();
         images = [];
         certificates = [];
         selectedUserType=null;
         image==null;
         selectedPlace=='';
        //Get.snackbar("Success", "Registered successfully");
        userId=="0"? Get.offAllNamed("/loginPage") : " ";
      } else {
        showCustomToast(context,  "Register Failed, ${data["message"] ?? "error"}",);
        //Get.snackbar("Login Failed", data["message"] ?? "error");
      }
    } catch (e, st) {
      print("Register Exception: $e");
      print("Stack Trace: $st");
    } finally {
      isLoading = false;
      update();
    }
  }
}
