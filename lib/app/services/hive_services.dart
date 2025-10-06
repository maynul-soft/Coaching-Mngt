import 'package:hive_flutter/adapters.dart';

class HiveServices {
  static const String resultBoxKey = 'resultBoxKey';
  static const String attendanceBoxKey = 'attendanceKey';
 static Future<void>initHive()async{
    await  Hive.initFlutter() ;
    Hive.openBox(resultBoxKey);
    Hive.openBox(attendanceBoxKey);
  }

}