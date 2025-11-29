class JobModel {
  String? id;
  String? jobTitle;
  String? jobDescription;
  String? companyDescription;
  String? jobType;
  DateTime? createdDate;
  DateTime? updatedDate;
  String? jobId;
  String? userId;
  String? salary;
  String? orgName;
  String? experience;
  String? userType;
  String? state;
  String? district;
  String? city;
  String? image;
  bool? isActive;
  int? v;
  int? totalApplicants;

  JobModel({
    this.id,
    this.jobTitle,
    this.jobDescription,
    this.companyDescription,
    this.jobType,
    this.createdDate,
    this.updatedDate,
    this.jobId,
    this.userId,
    this.salary,
    this.orgName,
    this.experience,
    this.userType,
    this.state,
    this.district,
    this.city,
    this.image,
    this.isActive,
    this.v,
    this.totalApplicants,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) => JobModel(
    id: json["_id"]?.toString(),
    jobTitle: json["jobTitle"],
    jobDescription: json["jobDescription"],
    companyDescription: json["companyDescription"],
    jobType: json["jobType"],
    createdDate: json['createdDate'] != null
        ? DateTime.tryParse(json['createdDate'].toString())
        : null,
    updatedDate: json['updatedDate'] != null
        ? DateTime.tryParse(json['updatedDate'].toString())
        : null,
    jobId: json["jobId"]?.toString(),
    userId: json["userId"]?.toString(),
    salary: json["salary"]?.toString(),
    orgName: json["orgName"]?.toString(),
    experience: json["experience"]?.toString(),
    userType: json["userType"]?.toString(),
    state: json["state"]?.toString(),
    district: json["district"]?.toString(),
    city: json["city"]?.toString(),
    image: json["image"]?.toString(),
    isActive: json["isActive"],
    v: json["__v"],
    totalApplicants: json["totalApplicants"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "jobTitle": jobTitle,
    "jobDescription": jobDescription,
    "companyDescription":companyDescription,
    "jobType": jobType,
    "createdDate": createdDate?.toIso8601String(),
    "updatedDate": updatedDate?.toIso8601String(),
    "jobId": jobId,
    "userId": userId,
    "salary": salary,
    "experience": experience,
    "userType": userType,
    "state": state,
    "district": district,
    "city": city,
    "image": image,
    "isActive": isActive,
    "__v": v,
    "totalApplicants": totalApplicants,
  };
}
