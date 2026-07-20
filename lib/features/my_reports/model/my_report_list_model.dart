import 'dart:convert';

class MyReportListModel {
  bool? success;
  List<Datum>? data;
  String? message;

  MyReportListModel({
    this.success,
    this.data,
    this.message,
  });

  factory MyReportListModel.fromRawJson(String str) => MyReportListModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MyReportListModel.fromJson(Map<String, dynamic> json) => MyReportListModel(
    success: json["success"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "message": message,
  };
}

class Datum {
  int? id; // Added ID field
  String? locationTitle;
  String? image;
  String? date;
  String? time;

  Datum({
    this.id,
    this.locationTitle,
    this.image,
    this.date,
    this.time,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"], // Added ID parsing
    locationTitle: json["location_title"],
    image: json["image"],
    date: json["date"],
    time: json["time"],
  );

  Map<String, dynamic> toJson() => {
    "id": id, // Added ID serialization
    "location_title": locationTitle,
    "image": image,
    "date": date,
    "time": time,
  };
}