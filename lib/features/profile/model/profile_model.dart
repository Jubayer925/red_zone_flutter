import 'dart:convert';

class ProfileModel {
  bool? success;
  Data? data;
  String? message;

  ProfileModel({
    this.success,
    this.data,
    this.message,
  });

  factory ProfileModel.fromRawJson(String str) =>
      ProfileModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
    success: json["success"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data?.toJson(),
    "message": message,
  };
}

class Data {
  String? name;
  String? email;
  String? phone;

  // NEW FIELDS
  String? image;       // can be null or URL
  bool? alert;         // true / false
  int? reportCount;    // count

  Data({
    this.name,
    this.email,
    this.phone,
    this.image,
    this.alert,
    this.reportCount,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    name: json["name"],
    email: json["email"],
    phone: json["phone"],

    // NEW PARSING
    image: json["image"],
    alert: json["alert"],
    reportCount: json["report_count"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "email": email,
    "phone": phone,

    // NEW FIELDS
    "image": image,
    "alert": alert,
    "report_count": reportCount,
  };
}