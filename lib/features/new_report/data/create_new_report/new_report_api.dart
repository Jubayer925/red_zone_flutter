import 'dart:convert';
import '../../../../networks/dio/dio.dart';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class NewReportApi {
  static final NewReportApi _singleton = NewReportApi._internal();
  NewReportApi._internal();
  static NewReportApi get instance => _singleton;

  Future<Map<String, dynamic>> sentReport({
    required String lat,
    required String long,
    required String title,
    required String details,
    required String value,
    required String date,
    required String time,
    required String additionalInfo,
    required String policeReport,
    required String crimeRef,
    required List<XFile> images, // <-- now it's a list
  }) async {
    try {
      List<MultipartFile> multipartImages = [];

      for (var img in images) {
        if (img.path.isNotEmpty) {
          String fileName = img.path.split('/').last;
          multipartImages.add(await MultipartFile.fromFile(img.path, filename: fileName));
        }
      }

      FormData formData = FormData.fromMap({
        "latitude": lat,
        "longitude": long,
        "title": title,
        "details": details,
        "value": value,
        "date": date,
        "time": time,
        "additional_info": additionalInfo,
        "police_report_status": policeReport,
        "crime_reference_number": crimeRef,
        "images[]": multipartImages, // <-- multiple images
      });

      Response response = await postHttp(Endpoints.createReport(), formData);

      if (response.statusCode == 200) {
        final data = json.decode(json.encode(response.data));
        ToastUtil.showShortToast("Report Submitted successfully");
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
