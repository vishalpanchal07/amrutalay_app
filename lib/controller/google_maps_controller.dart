import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../api/api_call.dart';
import '../model/google_maps_model.dart';

class GoogleMapsController extends GetxController {
  Rx<GoogleMapsModel?> googleMapsModel = Rx<GoogleMapsModel?>(null); // Use Rx<GoogleMapsModel?>
  var isLoading = false.obs;

  void currentLocationCall(String EmployeeID) {
    isLoading(true);
    APICall().googleLocationResponse(EmployeeID).then((value) {
      googleMapsModel(value);
      isLoading(false);
      update();
    }).catchError((error) {
      isLoading(false);
      print("API Error: $error");
    });
  }
}
