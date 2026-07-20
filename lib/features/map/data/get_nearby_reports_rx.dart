import 'dart:developer';
import 'package:aj_business26/features/map/model/nearby_reports_model.dart';
import 'package:dio/dio.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import 'get_nearby_reports.dart';


final class GetNearbyReportRx extends RxResponseInt<NearbyReportsModel> {
  final api = GetNearbyReportsApi.instance;

  GetNearbyReportRx({required super.empty, required super.dataFetcher});


  Future<NearbyReportsModel?> getNearbyList(dynamic lat, dynamic long) async {
    try {
      NearbyReportsModel data = await api.getNearby(lat, long);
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
