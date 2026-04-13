import 'package:get/get.dart';

import '../api/api_call.dart';

import '../model/manager_employee_list_model.dart';

class EmployeeController extends GetxController {
  RxList<EmployeeListModel> employeeModel = <EmployeeListModel>[].obs;
  late Future<EmployeeListModel> employeeObs;
  var selectedEmployeeDistibutor = Rx<EmployeeListModel?>(null);
  var isLoading = false.obs;
  RxString selectedEmployee = "Select Employee".obs;
  var selectedEmployeeID = "".obs;
  getEmployeeListData() async {
    isLoading(true);

    employeeObs = APICall().employeeListResponse();
    employeeObs.then((value) {
      employeeModel.clear();
      if (value.data != null) {

        employeeModel
            .addAll(value.data!.map((data) => EmployeeListModel(data: [data])));
      }
      isLoading(false);
      update();
    });
  }
}
