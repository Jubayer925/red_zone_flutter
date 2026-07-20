import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import 'api.dart';

final class ToggleAlertsRx extends RxResponseInt<Map<String, dynamic>> {
  final api = ToggleAlertsApi.instance;

  ToggleAlertsRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> toggleNow() async {
    try {
      Map<String, dynamic> data = await api.toggle();

      await handleSuccessWithReturn(data);

      return true;
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(Map<String, dynamic> data) {
    dataFetcher.sink.add(data);
    return data;
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      final message = error.response?.data?["message"] ?? "Something went wrong";
      ToastUtil.showShortToast(message);
    }

    log(error.toString());
    dataFetcher.sink.addError(error);

    return false;
  }
}