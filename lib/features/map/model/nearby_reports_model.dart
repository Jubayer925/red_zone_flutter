import 'dart:convert';

class NearbyReportsModel {
  bool? success;
  List<Datum>? data;
  String? message;

  NearbyReportsModel({
    this.success,
    this.data,
    this.message,
  });

  factory NearbyReportsModel.fromRawJson(String str) =>
      NearbyReportsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NearbyReportsModel.fromJson(Map<String, dynamic> json) =>
      NearbyReportsModel(
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(
            json["data"]!.map((x) => Datum.fromJson(x))),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
    "message": message,
  };
}

class Datum {
  int? id;
  String? locationTitle;
  String? latitude;
  String? longitude;
  String? distance;
  String? reportDetails; // ✅ ADDED FIELD
  String? image;
  String? date;
  String? time;

  Datum({
    this.id,
    this.locationTitle,
    this.latitude,
    this.longitude,
    this.distance,
    this.reportDetails, // ✅ ADDED
    this.image,
    this.date,
    this.time,
  });

  factory Datum.fromRawJson(String str) =>
      Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    locationTitle: json["location_title"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    distance: json["distance"],
    reportDetails: json["report_details"], // ✅ MAP ADDED
    image: json["image"],
    date: json["date"],
    time: json["time"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "location_title": locationTitle,
    "latitude": latitude,
    "longitude": longitude,
    "distance": distance,
    "report_details": reportDetails, // ✅ ADDED
    "image": image,
    "date": date,
    "time": time,
  };
}