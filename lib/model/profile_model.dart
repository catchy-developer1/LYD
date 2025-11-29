import 'package:locate_your_dentist/modules/auth/login_screen/login_controller.dart';

class ProfileModel {
  final String id;
  final String userId;
  final String name;
  final String martialStatus;
  final String? dob;
  final String userType;
  final String mobileNumber;
  final String email;
  final String location;
  final List<String> images;
  final List<String> certificates;
  final Map<String, dynamic> address;
  final Map<String, dynamic> details;
  final bool isActive;
  final DateTime? createdDate;
  final DateTime? updatedDate;
  List<ExperienceFieldModel> experienceDetails = [];

  ProfileModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.martialStatus,
    required this.dob,
    required this.userType,
    required this.mobileNumber,
    required this.email,
    required this.location,
    required this.images,
    required this.certificates,
    required this.address,
    required this.details,
    required this.isActive,
    this.createdDate,
    this.updatedDate,    this.experienceDetails = const [],

  });

  // factory ProfileModel.fromJson(Map<String, dynamic> json) {
  //   final detailsMap = json['details'] ?? {};
  //   final experiencesJson = detailsMap['details']?['experienceDetails'] ?? [];
  //   return ProfileModel(
  //     id: json['_id']?.toString() ?? '',
  //     userId: json['userId']?.toString() ?? '',
  //     name: json['name']?.toString() ?? '',
  //     dob: json['dob']?.toString() ?? '',
  //     userType: json['userType']?.toString() ?? '',
  //     mobileNumber: json['mobileNumber']?.toString() ?? '',
  //     email: json['email']?.toString() ?? '',
  //     location: json['location']?.toString() ?? '',
  //     images: (json['image'] as List<dynamic>?)
  //         ?.where((e) => e != null)
  //         .map((e) => e.toString()).toList() ?? [],
  //     certificates: (json['certificates'] as List<dynamic>?)
  //         ?.where((e) => e != null).map((e) => e.toString())
  //         .toList() ?? [],
  //     address: (json['address'] is Map<String, dynamic>)
  //         ? json['address'] as Map<String, dynamic>
  //         : {},
  //     details: (json['details'] is Map<String, dynamic>)
  //         ? json['details'] as Map<String, dynamic>
  //         : {},
  //     isActive: json['isActive'] ?? false,
  //     createdDate: json['createdDate'] != null
  //         ? DateTime.tryParse(json['createdDate'].toString())
  //         : null,
  //     updatedDate: json['updatedDate'] != null
  //         ? DateTime.tryParse(json['updatedDate'].toString())
  //         : null,
  //   experienceDetails: experiencesJson
  //         .map<ExperienceFieldModel>((e) => ExperienceFieldModel.fromJson(e))
  //         .toList(),
  //
  //   );
  // }
  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    final detailsMap = Map<String, dynamic>.from(json['details'] ?? {});

    return ProfileModel(
      id: json['_id']?.toString() ?? '',
      userId: json['userId']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      martialStatus: json['martialStatus']?.toString() ?? '',
      dob: json['dob']?.toString() ?? '',
      userType: json['userType']?.toString() ?? '',
      mobileNumber: json['mobileNumber']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      location: json['location']?.toString() ?? '',
      images: (json['image'] as List<dynamic>? ?? []).map((e) => e.toString()).toList(),
      certificates: (json['certificates'] as List<dynamic>? ?? []).map((e) => e.toString()).toList(),
      address: (json['address'] ?? {}) as Map<String, dynamic>,
      details: detailsMap,
      isActive: json['isActive'] ?? false,
      createdDate: json['createdDate'] != null ? DateTime.tryParse(json['createdDate']) : null,
      updatedDate: json['updatedDate'] != null ? DateTime.tryParse(json['updatedDate']) : null,

      experienceDetails: (detailsMap['experienceDetails'] as List<dynamic>? ?? [])
          .map((e) => ExperienceFieldModel.fromJson(e))
          .toList(),
    );
  }

}


// {
// "details": {
// "collegeDetails": {
// "ugDegree": {
// "name": "abc college",
// "degree": "B.D.S",
// "percentage": ""
// },
// "pgDegree": {
// "name": "abc college",
// "degree": "B.D.S",
// "percentage": ""
// }
// },
// "experienceDetails": [
// {
// "companyName": "smile dental",
// "experience": "4 years",
// "jobDescription": "dSAD dffsd dfsdf s dfsd"
// },
// {
// "companyName": "happy dental clinic",
// "experience": "2 years",
// "jobDescription": "Performed dental procedures and patient care"
// }
// ]
// }
// }
