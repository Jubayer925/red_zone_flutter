import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class NewReportController extends GetxController {

  final ImagePicker picker = ImagePicker();
  var lat = "23.8103".obs;
  var long = "90.4125".obs;
  var locationName = "Dhaka, Bangladesh".obs;
  var whatWasStolen = "".obs;
  var estimatedValue = "".obs;
  var stolenDate = "".obs;
  var stolenTime = "".obs;
  var additionalInfo = "".obs;
  var policeReport = "".obs;
  var crimeRef = "".obs;

  RxList<XFile> images = <XFile>[].obs;

  Future<void> pickImages() async {
    final List<XFile>? pickedFiles = await picker.pickMultiImage();

    if (pickedFiles != null) {
      images.addAll(
        pickedFiles.map((e) => XFile(e.path)).toList(),
      );
    }
  }

  void removeImage(int index) {
    images.removeAt(index);
  }
}