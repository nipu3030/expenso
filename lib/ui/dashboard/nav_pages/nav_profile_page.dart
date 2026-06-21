import 'package:expenso/data/local/helpers/db_helper.dart';
import 'package:expenso/domain/constants/app_constants.dart';
import 'package:expenso/domain/constants/app_routes.dart';
import 'package:expenso/ui/user_on_boarding/bloc/user_bloc.dart';
import 'package:expenso/ui/user_on_boarding/bloc/user_event.dart';
import 'package:expenso/ui/user_on_boarding/bloc/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NavProfilePage extends StatefulWidget {
  const NavProfilePage({super.key});

  @override
  State<NavProfilePage> createState() => _NavProfilePageState();
}

class _NavProfilePageState extends State<NavProfilePage> {
  DBHelper dbHelper = DBHelper.getInstance();

  @override
  void initState() {
    context.read<UserBloc>().add(UserDataEvent());
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<UserBloc,UserState>(
          builder:(context,state) {
          if(state is UserDataState){
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FlutterLogo(size: 100,),
                SizedBox(height: 20,),
                Text(state.newUser.name,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),),
                SizedBox(height: 20,),
                ElevatedButton(onPressed: () async {
                  SharedPreferences prefs = await SharedPreferences
                      .getInstance();
                  prefs.setInt(AppConstants.PREFS_USER_ID, 0);
                  Navigator.pushReplacementNamed(context, AppRoutes.LOGIN_PAGE);
                }, child: Text('Logout'))
              ],
            );
          }
          return Container();
          }
        ),
      )
    );
  }
}
