import 'package:expenso/domain/constants/app_constants.dart';
import 'package:expenso/domain/constants/app_routes.dart';
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();
   Timer(Duration(seconds: 4),() async {
     String page = AppRoutes.DASHBOARD_PAGE;
     SharedPreferences prefs = await SharedPreferences.getInstance();
     int prefsValue = prefs.getInt(AppConstants.PREFS_USER_ID) ?? 0;
     if(prefsValue>0){
       Navigator.pushReplacementNamed(context, page);
     } else {
       page = AppRoutes.LOGIN_PAGE;
       Navigator.pushReplacementNamed(context, page);
     }
   });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FlutterLogo(size: 70,),
            SizedBox(height: 11,),
            Text('Expenso',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),)
          ],
        ),
      ),
    );
  }
}


/*
 SharedPreferences prefs = await SharedPreferences.getInstance();
                          int? prefValue = await prefs.getInt(AppConstants.PREFS_USER_ID);
                          if(prefValue!=null){
                            Navigator.pushNamed(context, AppRoutes.DASHBOARD_PAGE);
 */