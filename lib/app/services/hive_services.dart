import 'package:hive_flutter/adapters.dart';

class HiveServices {
  static const String resultBoxKey = 'resultBoxKey';
 static Future<void>initHive()async{
    await  Hive.initFlutter() ;
    Hive.openBox(resultBoxKey);
  }

}