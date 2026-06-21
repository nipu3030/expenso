import 'package:expenso/domain/constants/app_routes.dart';
import 'package:expenso/ui/add_expense/add_expense_page.dart';
import 'package:expenso/ui/dashboard/bloc/expense_bloc.dart';
import 'package:expenso/ui/dashboard/bloc/expense_event.dart';
import 'package:expenso/ui/dashboard/nav_pages/nav_notification_page.dart';
import 'package:expenso/ui/dashboard/nav_pages/nav_profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'nav_pages/nav_home_page.dart';
import 'nav_pages/nav_stats_page.dart';

class DashboardPage extends StatefulWidget {
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  
  @override
  void initState() {
    context.read<ExpenseBloc>().add(FetchExpenseEvent());
    super.initState();
  }
  List<Widget> mNavPages = [
    NavHomePage(),
    NavStatsPage(),
    AddExpensePage(),
    NavNotificationPage(),
    NavProfilePage(),
  ];

  int selectedIndex = 0;

  @override
  Widget build(context) {
    return Scaffold(
        body: mNavPages[selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: selectedIndex,
            iconSize: 30,
            onTap: (index) {
              if(index==2){
                Navigator.pushNamed(context, AppRoutes.EXPENSE_PAGE);
                setState(() {});
              }else{
                selectedIndex=index;
                setState(() {});
              }
            },
            items: [
        BottomNavigationBarItem(icon: Icon(Icons.home_filled),
        activeIcon: Icon(Icons.home_filled, color: Colors.pink.shade200,), label: ""),
    BottomNavigationBarItem(icon: Icon(Icons.bar_chart_rounded),
    activeIcon: Icon(Icons.bar_chart_rounded,color: Colors.pink.shade200,),label: ""),
    BottomNavigationBarItem(icon: Container(
    height: 50,
    width: 50,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(11),
      color: Colors.pink.shade200
    )
    ,child: Icon(Icons.add,color: Colors.white,)),
   label: ""),
    BottomNavigationBarItem(icon: Icon(Icons.notifications),
    activeIcon: Icon(Icons.notifications,color: Colors.pink.shade200,),label: ""),
    BottomNavigationBarItem(icon: Icon(Icons.person),
    activeIcon: Icon(Icons.person,color: Colors.pink.shade200,),label: ""),
    ],
    )
    ,
    );
  }
}
