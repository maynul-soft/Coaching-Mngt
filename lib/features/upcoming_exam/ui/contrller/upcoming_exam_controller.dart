import 'dart:convert';

import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:chemistry/app/services/hive_services.dart';
import 'package:chemistry/features/upcoming_exam/data/models/upcoming_exam_model.dart';
import 'package:logger/logger.dart';

import '../../../../common/controller/auth_controller.dart';
import '../../../../common/data/network/network_client.dart';
import '../../../../common/data/network/urls.dart';

class UpcomingExamController extends GetxController {
  List<UpcomingExamModel> upcomingExamList = [];
  final String cacheKey = 'upcomingCacheKey';
  bool isLoading = false;

  Future<void> getUpcomingExamData() async {
    var box = Hive.box(HiveServices.upComingBoxKey);

    String? cache = box.get(cacheKey);

    if (cache != null && cache != 'null') {
      var decodedCache = jsonDecode(cache) as List;
      upcomingExamList =
          decodedCache.map((e) => UpcomingExamModel.fromJson(e)).toList();
      update();
    } else {
      isLoading = true;
      update();
    }

    String id = AuthController.userId.toString();
    String password = AuthController.password.toString();

    Map<String, String> fields = {'id': id, 'password': password};
    NetworkResponse response = await NetworkClient.multiPartRequest(
        url: Urls.upcomingExamUrl, fields: fields);

    String encodedResponse = jsonEncode(response.listBody);

    if (response.statusCode == 200 && cache != encodedResponse) {
      try {
        box.put(cacheKey, encodedResponse);
        upcomingExamList = response.listBody!
            .map((e) => UpcomingExamModel.fromJson(e))
            .toList();
        update();
        Logger().i(upcomingExamList[0].name);
      } catch (e) {
        Logger().i(e.toString());
        upcomingExamList = [];
      }
    }
    isLoading = false;
    update();
  }
}
