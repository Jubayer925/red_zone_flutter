import 'dart:developer';
import 'package:dio/dio.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import '../../model/my_report_list_model.dart';
import 'get_my_report_list.dart';


final class GetMyReportListRx extends RxResponseInt<MyReportListModel> {
  final api = GetMyReportListApi.instance;

  GetMyReportListRx({required super.empty, required super.dataFetcher});


  Future<MyReportListModel?> getReportList(dynamic status) async {
    try {
      MyReportListModel data = await api.getList(status);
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
