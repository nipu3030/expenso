import 'package:expenso/ui/add_expense/add_expense_page.dart';
import 'package:expenso/ui/dashboard/dashboard_page.dart';
import 'package:expenso/ui/user_on_boarding/login/login_page.dart';
import 'package:expenso/ui/splash/splash_page.dart';
import 'package:flutter/material.dart';
import 'package:expenso/ui/user_on_boarding/sign_up/sign_up_page.dart';

class AppRoutes {

  static const String SPLASH_PAGE = '/';
  static const String LOGIN_PAGE = '/login';
  static const String SIGNUP_PAGE = '/signup';
  static const String DASHBOARD_PAGE = '/dashboard';
  static const String EXPENSE_PAGE = '/expense';

  static Map<String,WidgetBuilder> mRoutes = {
    SPLASH_PAGE : (_) => SplashPage(),
    LOGIN_PAGE : (_) => LoginPage(),
    SIGNUP_PAGE : (_) => SignUpPage(),
    DASHBOARD_PAGE : (_) => DashboardPage(),
    EXPENSE_PAGE : (_) => AddExpensePage()
  };
}