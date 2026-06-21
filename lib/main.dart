import 'package:expenso/data/local/helpers/db_helper.dart';
import 'package:expenso/domain/constants/app_routes.dart';
import 'package:expenso/ui/dashboard/bloc/expense_bloc.dart';
import 'package:expenso/ui/user_on_boarding/bloc/user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(MultiBlocProvider(providers: [
    BlocProvider(create: (context)=> UserBloc(dbHelper: DBHelper.getInstance())),
    BlocProvider(create: (context)=> ExpenseBloc(dbHelper: DBHelper.getInstance()))
  ], child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: AppRoutes.SPLASH_PAGE,
      routes: AppRoutes.mRoutes,
    );
  }
}

