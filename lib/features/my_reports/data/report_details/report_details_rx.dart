import 'dart:developer';
import 'package:aj_business26/features/my_reports/data/report_details/report_details_api.dart';
import 'package:aj_business26/features/my_reports/model/report_details_model.dart';
import 'package:dio/dio.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';

final class GetMyReportDetailsRx extends RxResponseInt<ReportDetailsModel> {
  final api = GetMyReportDetailsApi.instance;

  GetMyReportDetailsRx({required super.empty, required super.dataFetcher});


  Future<ReportDetailsModel?> getReportDetails(dynamic id) async {
    try {
      ReportDetailsModel data = await api.getDetails(id);
      print("$data");
      return handleSuccessWithReturn(data);
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }


  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(error.response!.data["message"]);
      } else if (error.response!.statusCode == 401) {
        NavigationService.navigateTo(Routes.loginScreen);
      }
      else {
        ToastUtil.showShortToast(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return null;
  }
}
