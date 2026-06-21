import 'package:expenso/domain/constants/app_constants.dart';
import 'package:expenso/domain/constants/app_routes.dart';
import 'package:expenso/domain/ui_helper/input_decoration.dart';
import 'package:expenso/ui/user_on_boarding/bloc/user_bloc.dart';
import 'package:expenso/ui/user_on_boarding/bloc/user_event.dart';
import 'package:expenso/ui/user_on_boarding/bloc/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatelessWidget {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  bool isPassVisible = false;

  GlobalKey<FormState> logInformState = GlobalKey<FormState>();
  bool isLoading = false;

  @override
  Widget build(context) {
    return Scaffold(
      body: Center(
        child: Form(
          key: logInformState,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Hi, Welcome Back!', style: TextStyle(fontSize: 34)),
                SizedBox(height: 11),
                TextFormField(
                  controller: emailController,
                  validator: (value) {
                    RegExp emailRegExp = RegExp(
                      r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$",
                    );
                    if (value == null || value.isEmpty) {
                      return 'Please Fill Your Email';
                    } else if (!emailRegExp.hasMatch(value)) {
                      return 'Please Enter a Valid Email';
                    } else {
                      return null;
                    }
                  },
                  keyboardType: TextInputType.emailAddress,
                  decoration: mFiedlDecor(hint: 'Email', labelText: 'Email'),
                ),
                SizedBox(height: 11),
                StatefulBuilder(
                  builder: (context, sS) => TextFormField(
                    controller: passController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please Fill Your Password.';
                      } else {
                        return null;
                      }
                    },
                    obscureText: !isPassVisible,
                    decoration: mFiedlDecor(
                      hint: 'Password',
                      labelText: 'Password',
                      isPassField: true,
                      isPassVisible: isPassVisible,
                      callBack: () {
                        isPassVisible = !isPassVisible;
                        sS(() {});
                      },
                    ),
                  ),
                ),
                SizedBox(height: 10,),
                BlocConsumer<UserBloc,UserState>(
                  listener: (_,state){
                    if(state is UserLoadingState){
                      isLoading = true;
                    }
                    
                    if(state is UserSuccessState){
                      isLoading = false;
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Login Successful'),backgroundColor: Colors.green,),);
                      Navigator.pushReplacementNamed(context, AppRoutes.DASHBOARD_PAGE);
                    }
                    
                    if(state is UserFailureState){
                      isLoading = false;
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.errorMsg),backgroundColor: Colors.red,));
                    }
                  },
                  builder: (context,state) {
                    return SizedBox(
                      height: 50,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          if (logInformState.currentState!.validate()){
                            context.read<UserBloc>().add(UserLogInEvent(pass: passController.text, email: emailController.text));
                          }

                        },
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.pink.shade200,foregroundColor: Colors.white),
                        child: isLoading ? Row(
                          children: [
                            CircularProgressIndicator(color: Colors.white,),
                            SizedBox(width: 20,),
                            Text('Logging User.')
                          ],
                        ) : Text('Log In',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                      ),
                    );
                  }
                ),
                SizedBox(height: 5),
                Center(
                  child: InkWell(
                    splashColor: null,
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.SIGNUP_PAGE),
                    child: Text.rich(
                      TextSpan(
                        text: "Don't have an Account.",
                        children: [
                          TextSpan(
                            text: 'Create Now.',
                            style: TextStyle(
                              color: Colors.pink.shade200,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
