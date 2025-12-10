import 'dart:convert';

import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:chemistry/app/services/hive_services.dart';
import 'package:logger/logger.dart';
import '../../../../common/controller/auth_controller.dart';
import '../../../../common/data/network/network_client.dart';
import '../../../../common/data/network/urls.dart';
import '../../data/models/resultModel.dart';

class ResultController extends GetxController {
  List<ResultModel> examList = [];
  List<ResultModel> filteredList = [];
  List<ResultModel> onChangeList = [];
  bool isLoading = false;
  final String cacheKey = 'resultsKey';

  Future<void> getResultListData() async {
    var box = Hive.box(HiveServices.resultBoxKey);
    var cache = box.get(cacheKey);

    if (cache != null && cache != 'null') {
      var decodedCache = jsonDecode(cache);
      examList = (decodedCache[0] as List)
          .map((e) => ResultModel.fromJson(e))
          .toList();
      filteredList = examList;
      update();
    }else{
      isLoading = true;
      update();
    }

    String id = AuthController.userId.toString();
    String password = AuthController.password.toString();

    Map<String, String> fields = {'id': id, 'password': password};
    NetworkResponse response = await NetworkClient.multiPartRequest(
        url: Urls.resultUrl, fields: fields);

    Logger().e(response.listBody?[0] ?? '');


    if (response.statusCode == 200 && cache != jsonEncode(response.listBody)) {
      box.put(cacheKey, jsonEncode(response.listBody));

      examList = (response.listBody![0] as List)
          .map((e) => ResultModel.fromJson(e))
          .toList();
      // Logger().i(examList[0].name);

      filteredList = examList;
      isLoading = false;
      update();
      Logger().i(examList.runtimeType);
    }
  }

  filterData(String value) {
    filteredList = examList
        .where((e) => e.examName.toLowerCase().contains(value.toLowerCase()))
        .toList();
    update();
  }

  onChange(String value) {
    onChangeList = examList
        .where((e) => e.examName.toLowerCase().contains(value.toLowerCase()))
        .toList();
    filteredList = onChangeList;
    if (value.isEmpty) {
      filteredList = examList;
    }
    update();
  }
}
