import 'dart:convert';

class ReportDetailsModel {
  bool? success;
  Data? data;
  String? message;

  ReportDetailsModel({
    this.success,
    this.data,
    this.message,
  });

  factory ReportDetailsModel.fromRawJson(String str) => ReportDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ReportDetailsModel.fromJson(Map<String, dynamic> json) => ReportDetailsModel(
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
  int? reportId;
  Location? location;
  String? details;
  String? value;
  String? date;
  String? time;
  String? additionalInfo;
  String? policeReportStatus;
  String? crimeReferenceNumber;
  String? createdAtDate;
  String? createdAtTime;
  List<Image>? images;

  Data({
    this.reportId,
    this.location,
    this.details,
    this.value,
    this.date,
    this.time,
    this.additionalInfo,
    this.policeReportStatus,
    this.crimeReferenceNumber,
    this.createdAtDate,
    this.createdAtTime,
    this.images,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    reportId: json["report_id"],
    location: json["location"] == null ? null : Location.fromJson(json["location"]),
    details: json["details"],
    value: json["value"],
    date: json["date"],
    time: json["time"],
    additionalInfo: json["additional_info"],
    policeReportStatus: json["police_report_status"],
    crimeReferenceNumber: json["crime_reference_number"],
    createdAtDate: json["created_at_date"],
    createdAtTime: json["created_at_time"],
    images: json["images"] == null ? [] : List<Image>.from(json["images"]!.map((x) => Image.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "report_id": reportId,
    "location": location?.toJson(),
    "details": details,
    "value": value,
    "date": date,
    "time": time,
    "additional_info": additionalInfo,
    "police_report_status": policeReportStatus,
    "crime_reference_number": crimeReferenceNumber,
    "created_at_date": createdAtDate,
    "created_at_time": createdAtTime,
    "images": images == null ? [] : List<dynamic>.from(images!.map((x) => x.toJson())),
  };
}

class Image {
  String? type;
  String? url;

  Image({
    this.type,
    this.url,
  });

  factory Image.fromRawJson(String str) => Image.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Image.fromJson(Map<String, dynamic> json) => Image(
    type: json["type"],
    url: json["url"],
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "url": url,
  };
}

class Location {
  String? title;
  String? latitude;
  String? longitude;

  Location({
    this.title,
    this.latitude,
    this.longitude,
  });

  factory Location.fromRawJson(String str) => Location.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Location.fromJson(Map<String, dynamic> json) => Location(
    title: json["title"],
    latitude: json["latitude"],
    longitude: json["longitude"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "latitude": latitude,
    "longitude": longitude,
  };
}
