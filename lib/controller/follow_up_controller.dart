import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../api/api_call.dart';
import '../model/follow_up_list_model.dart';

class FollowUpListController extends GetxController {
  RxList<FollowUpListModel> followUpList = <FollowUpListModel>[].obs;
  late Future<FollowUpListModel> followUpObs;
  var isLoading = false.obs;


}