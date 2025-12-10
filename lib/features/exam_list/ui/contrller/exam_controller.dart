import 'dart:convert';

import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:chemistry/app/services/hive_services.dart';
import 'package:logger/logger.dart';
import '../../../../common/controller/auth_controller.dart';
import '../../../../common/data/network/network_client.dart';
import '../../../../common/data/network/urls.dart';
import '../../data/models/exam_model.dart';

class ExamController extends GetxController {
  List<ExamModel> examList = [];
  List<ExamModel> filteredList = [];
  List<ExamModel> onChangeList = [];
  final String cacheKey = 'cacheKey';
  bool isLoading = false;

  Future<void> getExamListData() async {
    var box = Hive.box(HiveServices.resultBoxKey);

    String? cache = box.get(cacheKey);

    if (cache != null && cache != 'null') {
      var decodedCache = jsonDecode(cache);

      examList =
          (decodedCache![0] as List).map((e) => ExamModel.fromJson(e)).toList();
      filteredList = examList;

      update();

      Logger().w(examList);

    } else {
      isLoading = true;
      update();
    }

    String id = AuthController.userId.toString();
    String password = AuthController.password.toString();

    Map<String, String> fields = {'id': id, 'password': password};

    NetworkResponse response = await NetworkClient.multiPartRequest(
        url: Urls.examListUrl, fields: fields);

    // Logger().e(response.listBody?[0] ?? '');

    if (response.statusCode == 200 && cache != jsonEncode(response.listBody)) {
      box.put(cacheKey, jsonEncode(response.listBody));

      examList = (response.listBody![0] as List)
          .map((e) => ExamModel.fromJson(e))
          .toList();
      Logger().i(examList[0].name);

      filteredList = examList;
      Logger().w(examList.runtimeType);

      isLoading = false;
      update();
    }
  }

  filterData(String value) {
    filteredList = examList
        .where((e) => e.name.toLowerCase().contains(value.toLowerCase()))
        .toList();
    update();
  }

  onChange(String value) {
    onChangeList = examList
        .where((e) => e.name.toLowerCase().contains(value.toLowerCase()))
        .toList();
    filteredList = onChangeList;
    if (value.isEmpty) {
      filteredList = examList;
    }
    update();
  }
}
