import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rxdart/rxdart.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import 'new_report_api.dart';

final class NewReportRx extends RxResponseInt<Map<String, dynamic>> {
  final api = NewReportApi.instance;

  NewReportRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  /// Call this method to update profile
  Future<bool>addReport({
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
      // Send the request to the API
      Map<String, dynamic> data = await api.sentReport(
        lat: lat,
        long: long,
        title: title,
        details: details,
        value: value,
        date: date,
        time: time,
        additionalInfo: additionalInfo,
        policeReport: policeReport,
        crimeRef: crimeRef,
        images: images,

      );

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(Map<String, dynamic> data) {
    log("✅ report update successful");
    return data;
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      final message = error.response?.data["message"] ?? "Something went wrong";
      ToastUtil.showShortToast(message);
    } else {
      ToastUtil.showShortToast("Unknown error occurred");
    }

    log("❌ Error: $error");
    dataFetcher.sink.addError(error);
    return false;
  }
}
