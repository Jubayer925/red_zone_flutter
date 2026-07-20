import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';


final class EditProfileApi {

  static final  EditProfileApi _singleton = EditProfileApi._internal();

  EditProfileApi._internal();

  static  EditProfileApi get instance => _singleton;

  Future<Map<String, dynamic>> edit({
    required String email,
    required String name,
    required String phone,
    XFile? profile_picture,
  }) async {
    try {

      MultipartFile? multipartImage;

      if (profile_picture != null && profile_picture.path.isNotEmpty) {
        String fileName = profile_picture.path.split('/').last;
        multipartImage = await MultipartFile.fromFile(
          profile_picture.path,
          filename: fileName,
        );
      } else {
        multipartImage = null;
      }

      // Create the request data map
      FormData data = FormData.fromMap({
        "email": email,
        "name": name,
        "phone": phone,
        if (multipartImage != null) "image": multipartImage,
      });
      // Make the POST request
      Response response = ( await postHttp(Endpoints.updateProfile(), data));

      if (response.statusCode == 200) {
        final data = json.decode(json.encode(response.data));
        return data;

      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      print("Error during signup: $error");
      rethrow;
    }
  }
}
