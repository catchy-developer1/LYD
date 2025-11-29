class WebinarModel {
  String? id;
  String? webinarTitle;
  String? webinarDescription;
  DateTime? createdDate;
  DateTime? updatedDate;
  int? webinarId;
  String? userId;
  String? userType;
  String? state;
  String? district;
  String? city;
  bool? isActive;
  int? v;

  WebinarModel({
    this.id,
    this.webinarTitle,
    this.webinarDescription,
    this.createdDate,
    this.updatedDate,
    this.webinarId,
    this.userId,
    this.userType,
    this.state,
    this.district,
    this.city,
    this.isActive,
    this.v,
  });

  factory WebinarModel.fromJson(Map<String, dynamic> json) => WebinarModel(
    id: json["_id"],
    webinarTitle: json["webinarTitle"],
    webinarDescription: json["webinarDescription"],
    createdDate: json['createdDate'] != null
        ? DateTime.tryParse(json['createdDate'].toString())
        : null,
    updatedDate: json['updatedDate'] != null
        ? DateTime.tryParse(json['updatedDate'].toString())
        : null,
    webinarId: json["webinarId"],
    userId: json["userId"],
    userType: json["userType"],
    state: json["state"],
    district: json["district"],
    city: json["city"],
    isActive: json["isActive"],
    v: json["__v"],
  );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "webinarTitle": webinarTitle,
    "webinarDescription": webinarDescription,
    "createdDate": createdDate?.toIso8601String(),
    "updatedDate": updatedDate?.toIso8601String(),
    "webinarId": webinarId,
    "userId": userId,
    "userType": userType,
    "state": state,
    "district": district,
    "city": city,
    "isActive": isActive,
    "__v": v,
  };
}
