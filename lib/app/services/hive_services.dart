import 'package:hive_flutter/adapters.dart';

class HiveServices {
  static const String resultBoxKey = 'resultBoxKey';
  static const String attendanceBoxKey = 'attendanceKey';
  static const String upComingBoxKey = 'upcoming-box-key';
  static const String resultsBoxKey = 'results-box-key';
 static Future<void>initHive()async{
    await  Hive.initFlutter() ;
    Hive.openBox(resultBoxKey);
    Hive.openBox(attendanceBoxKey);
    Hive.openBox(upComingBoxKey);
    Hive.openBox(resultBoxKey);
  }

}