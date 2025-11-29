import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
//import 'package:locate_your_dentist/utills/constants.dart';
import 'package:http/http.dart'as http;
import 'package:get_storage/get_storage.dart';
import 'package:locate_your_dentist/utills/constants.dart';
import 'package:get/get.dart';
class Api {
  static final userInfo = GetStorage();

  Future<http.Response> loginUser(String email, String password) async {
    String url = "${AppConstants.baseUrl}${AppConstants.userUrl}${AppConstants
        .loginUrl}";
    print('api login url $url');
    try {
      final response = await http.post(
        Uri.parse(url),
        body: {
          'email': email,
          'password': password,
        },
      );
      print('api response ${response.body}');
      print('${email} password${password}');
      if (response.statusCode == 200) {
        return response;
      } else {
        throw "Login failed: Unable to communicate with the server";
      }
    } catch (e) {
      throw "Login failed: $e";
    }
  }

  Future<http.Response> registerUser(String userId,String userType,
      String fullName,String martialStatus,String dob,
      String mobile,
      String email,
      String address,
      String? confirmPassword,
      String taluk,
      String district,
      String city,
      String pinCode,
      String? typeName,
      List<File>? image,
      List<File>? certificate,final Map<String, dynamic>? details,String? description,String? services,String? location,String? website) async {
    var url = Uri.parse(
        "${AppConstants.baseUrl}${AppConstants.userUrl}${AppConstants.registerUrl}");

    var request = http.MultipartRequest('POST', url);

    // Fields
    request.fields['userId'] = userId;
    request.fields['name'] = fullName;
    request.fields['dob']=dob;
    request.fields['martialStatus']=martialStatus;
     request.fields['description'] = description??"";
    request.fields['password'] = confirmPassword??"";
    request.fields['userType'] = userType;
    request.fields['email'] = email;
    request.fields['mobileNumber'] = mobile;
    request.fields['location'] = location??"";
    request.fields['address'] = jsonEncode({
      "state": taluk??"",
      "district": district??"",
      "city": city??"",
      "pincode": pinCode??"",
      "address": address??"",
    });

    request.fields['details'] = jsonEncode({
      "name": typeName??"",
      // "description":description??"",
      "services":services??"",
      "website":website??"",
      ...details!["details"]
      // "details":details
    });
    if (image != null) {
      for (var img in image) {
        request.files.add(await http.MultipartFile.fromPath('image', img.path));
      }
    }
    if (certificate != null) {
      for (var cert in certificate) {
        request.files.add(
            await http.MultipartFile.fromPath('certificates', cert.path));
      }
    }
    request.fields.forEach((key, value) {
      print("$key : $value");
    });
    request.files.forEach((file) {
      print("Field: ${file.field}, Filename: ${file.filename}, Path: ${file.filename}");
    });
    try {
      var streamedResponse = await request.send();

      var response = await http.Response.fromStream(streamedResponse);
      print("REGISTER RESPONSE = ${response.body}");

      if (response.statusCode != 200) {
        throw "Registration failed: Server returned ${response.statusCode}";
      }

      return response;
    } catch (e) {
      throw "Registration failed: $e";
    }
  }

  Future<http.Response> getUserDetails(
      {String? userType,
        String? state,
        String? district,
        String? city,String? searchText}) async {
    String url =
        "${AppConstants.baseUrl}${AppConstants.userUrl}${AppConstants.getProfileListUrl}";
    print('API getProfileListUrl $url');
    String? token = Api.userInfo.read('token');
    try {
      final headers = <String, String>{
        'Content-Type': 'application/json',
      };

      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }

      Map<String, String?> filters = {
        'userType': userType,
        'state': state,
        'district': district,
        'city': city
      };
      Map<String, String> cleanedFilters = {};
      filters.forEach((key, value) {
        if (value != null && value.isNotEmpty) {
          cleanedFilters[key] = value;
        }});

      final body = jsonEncode({'search':searchText,'filters': cleanedFilters});
      print('req body$body');
      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: body,);
      print('API response: ${response.body}');
      return response;
    } catch (e) {
      throw "Failed to fetch user details: $e";
    }
  }
  Future<http.Response> getJobListAdmin() async {
    String url =
        "${AppConstants.baseUrl}${AppConstants.jobUrl}${AppConstants.getJobListAdmin}";
    print('API getJobListAdmin $url');
    String? token = Api.userInfo.read('token');
    try {
      final String token = Api.userInfo.read('token') ?? "";

      final response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        //body: jsonEncode(body),
      );
      print('api job response ${response.body}');
      return response;
    } catch (e) {
      throw "Failed to fetch job details: $e";
    }
  }
  Future<http.Response> getJobListJobSeekers(String search) async {
    String url =
        "${AppConstants.baseUrl}${AppConstants.jobUrl}${AppConstants.getJobListJobSeekers}";
    print('API getJobListAdmin $url');
    String? token = Api.userInfo.read('token');
    try {
      final String token = Api.userInfo.read('token') ?? "";

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({
          'search': search.trim(),

        }),
      );
      print('api getJobListJobSeekers ${response.body}');
      return response;
    } catch (e) {
      throw "Failed to fetch job details: $e";
    }
  }
  Future<http.Response> getJobSeekersAppliedLists(String jobSeekerId) async {
    String url =
        "${AppConstants.baseUrl}${AppConstants.jobUrl}${AppConstants.getJobSeekersAppliedLists}";
    print('API getJobListAdmin $url');
    String? token = Api.userInfo.read('token');
    try {
      final String token = Api.userInfo.read('token') ?? "";

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({
          'jobSeekerId':jobSeekerId
        }),
      );
      print('api getJobListJobSeekers ${response.body}');
      return response;
    } catch (e) {
      throw "Failed to fetch job details: $e";
    }
  }

  Future<http.Response> applyJobsJobseekers(String jobId,String jobSeekersId,String userType) async {
    String url =
        "${AppConstants.baseUrl}${AppConstants.jobUrl}${AppConstants.applyJobsJobSeekers}";
    print('API applyJobsJobSeekers $url');
    String? token = Api.userInfo.read('token');
    try {
      final String token = Api.userInfo.read('token') ?? "";

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({
          'jobId': jobId,
          'jobSeekerId': jobSeekersId,
          'userType': userType,
        }),
      );
      print('api applyJobsJobSeekers ${response.body}');
      print('api applyJobsJob $jobId $jobSeekersId $userType');

      return response;
    } catch (e) {
      throw "Failed to applyJobsJobSeekers job details: $e";
    }
  }
  Future<http.Response> postJobsAdmin(String jobId,String userId,String userType,String jobType,String orgName, String jobTitle,String jobDescription,String salary,String qualification,String experience,String state,String district,String city) async {
    String url =
        "${AppConstants.baseUrl}${AppConstants.jobUrl}${AppConstants.postJobsAdminUrl}";
    print('API applyJobsJobSeekers $url');
    String? userId=Api.userInfo.read('userId');
    String? userType=Api.userInfo.read('userType');
    try {
      final String token = Api.userInfo.read('token') ?? "";
      final requestBody = {
        'jobId': jobId,
        'jobType': jobType,
        'userId': userId,
        'userType': userType,
        'orgName': orgName,
        'jobTitle': jobTitle,
        'jobDescription': jobDescription,
        'salary': salary,
        'qualification': qualification,
        'experience': experience,
        'state': state,
        'city': city,
        'district': district,
      };
      print("Request Body: ${jsonEncode(requestBody)}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(requestBody),
      );
      print('api applyJobsJobSeekers ${response.body}');
      print('api applyJobsJob $jobId jobtype $jobType type $userType userid$userId ');

      return response;
    } catch (e) {
      throw "Failed to applyJobsJobSeekers job details: $e";
    }
  }
  Future<http.Response> postWebinarAdmin(String webinarId,String userId,String userType,String orgName, String webinarTitle,String webinarDescription,String webinarLink,String webinarDate,String startTime,String endTime,String state,String district,String city) async {
    String url =
        "${AppConstants.baseUrl}${AppConstants.jobUrl}${AppConstants.postWebinarAdminUrl}";
    print('API applyJobsJobSeekers $url');
    try {
      final String token = Api.userInfo.read('token') ?? "";
      final requestBody = {
        'webinarId': webinarId,
        'webinarTitle': webinarTitle,
        'userId': userId,
        'userType': userType,
        'orgName':orgName,
        'webinarDescription': webinarDescription,
        'details': {
          'webinarLink': webinarLink,
          'webinarDate': webinarDate,
          'startTime': startTime,
          'endTime': endTime,
        },
        'state': state,
        'city': city,
        'district': district,
      };
      print("Request Body: ${jsonEncode(requestBody)}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(requestBody),
      );
      print('api applyJobsJobSeekers ${response.body}');

      return response;
    } catch (e) {
      throw "Failed to applyJobsJobSeekers job details: $e";
    }
  }
  Future<http.Response> getWebinarListAdmin() async {
    String url =
        "${AppConstants.baseUrl}${AppConstants.jobUrl}${AppConstants.getWebinarListAdmin}";
    print('API getJobListAdmin $url');
    String? token = Api.userInfo.read('token');
    try {
      final String token = Api.userInfo.read('token') ?? "";

      final response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        //body: jsonEncode(body),
      );
      print('api job response ${response.body}');
      return response;
    } catch (e) {
      throw "Failed to fetch job details: $e";
    }
  }
  Future<http.Response> getProfileByUserId(
      String userId,
        ) async {
    String url =
        "${AppConstants.baseUrl}${AppConstants.userUrl}${AppConstants.getProfileById}";
    print('API getProfileListUrl $url');
    String? token = Api.userInfo.read('token');
    try {
      final headers = <String, String>{
        'Content-Type': 'application/json',
      };

      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode({'userId':userId}),);
      print('request$userId');
      print('API response: ${response.body}');
      return response;
    } catch (e) {
      throw "Failed to fetch user details: $e";
    }
  }

  Future<http.Response> getJobByJobId(
      String jobId,String isActive
      ) async {
    String url =
        "${AppConstants.baseUrl}${AppConstants.jobUrl}${AppConstants.getJobById}";
    print('API getJob id Url $url');
    String? token = Api.userInfo.read('token');
    try {
      final headers = <String, String>{
        'Content-Type': 'application/json',
      };

      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode({'jobId':jobId,'isActive':isActive}),);
      print('request$jobId');
      print('API response: ${response.body}');
      return response;
    } catch (e) {
      throw "Failed to fetch job details: $e";
    }
  }
}

