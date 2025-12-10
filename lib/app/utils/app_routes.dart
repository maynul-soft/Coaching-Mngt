import 'package:flutter/material.dart';
import 'package:chemistry/features/auth/ui/screens/login_screen.dart';
import 'package:chemistry/features/comming_soon_screen.dart';
import 'package:chemistry/features/exam_list/ui/screens/exam_list_screen.dart';
import 'package:chemistry/features/home/ui/screens/home_screen.dart';
import 'package:chemistry/features/notification/ui/screens/notification_screen.dart';
import 'package:chemistry/features/result/ui/screens/result_screen.dart';
import 'package:chemistry/features/upcoming_exam/ui/screens/upcoming_exam_screen.dart';
import '../../features/attendance/ui/screens/attendace_screen.dart';
import '../../features/auth/ui/screens/splash_screen.dart';

class AppRoutes{
  static Route<dynamic> routes (RouteSettings setting) {
    late final Widget screenWidgets;
    if (setting.name == SplashScreen.name) {
      screenWidgets = const SplashScreen();
    }else if(setting.name == LoginScreen.name){
      screenWidgets = const LoginScreen();
    }else if(setting.name ==  UpcomingExamScreen.name ){
      screenWidgets = const UpcomingExamScreen();
    }else if(setting.name ==  HomeScreen.name ){
      screenWidgets = const HomeScreen();
    }else if(setting.name ==  AttendanceScreen.name ){
      screenWidgets = const AttendanceScreen();
    }else if(setting.name ==  ExamListScreen.name ){
      screenWidgets = const ExamListScreen();
    }else if(setting.name ==  ResultScreen.name ){
      screenWidgets = const ResultScreen();
    }else if(setting.name ==  ComingSoonScreen.name ){
      screenWidgets = const ComingSoonScreen();
    }else if(setting.name ==  NotificationScreen.name ){
      screenWidgets = const NotificationScreen();
    }
    return MaterialPageRoute(builder: (context) => screenWidgets);
  }
}