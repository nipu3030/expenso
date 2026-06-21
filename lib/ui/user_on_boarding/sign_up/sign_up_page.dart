import 'package:expenso/data/local/models/user_model.dart';
import 'package:expenso/domain/constants/app_routes.dart';
import 'package:expenso/domain/ui_helper/input_decoration.dart';
import 'package:expenso/ui/user_on_boarding/bloc/user_bloc.dart';
import 'package:expenso/ui/user_on_boarding/bloc/user_event.dart';
import 'package:expenso/ui/user_on_boarding/bloc/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpPage extends StatelessWidget {

  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController mobController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController confirmPassController = TextEditingController();
  bool isPassVisible = false;

  GlobalKey<FormState> formState = GlobalKey<FormState>();

  bool isLoading = false;

  @override
  Widget build(context) {
    return Scaffold(
      body: Center(
        child: Form(
          key: formState,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hi, Create Account!', style: TextStyle(fontSize: 34),),
                SizedBox(height: 11,),
                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Fill Your Name.';
                    } else {
                      return null;
                    }
                  },
                  controller: nameController,
                  decoration: mFiedlDecor(hint: 'Name', labelText: 'Name'),
                ),
                SizedBox(height: 11,),
                TextFormField(
                  validator: (value) {
                    RegExp emailRegExp = RegExp(
                        r"^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$");
                    if (value == null || value.isEmpty) {
                      return 'Please Fill Your Email';
                    } else if (!emailRegExp.hasMatch(value)) {
                      return 'Please Enter a Valid Email';
                    } else {
                      return null;
                    }
                  },
                  keyboardType: TextInputType.emailAddress,
                  controller: emailController,
                  decoration: mFiedlDecor(hint: 'Email', labelText: 'Email'),
                ),
                SizedBox(height: 11,),
                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Fill Your Mobile Number.';
                    } else if (value.length != 10) {
                      return 'Please Enter 10 digit Valid Mobile Number.';
                    } else {
                      return null;
                    }
                  },
                  controller: mobController,
                  decoration: mFiedlDecor(
                      hint: 'Mobile Number', labelText: 'Mobile No.'),
                ),
                SizedBox(height: 11,),
                StatefulBuilder(
                  builder: (_, sS) =>
                      TextFormField(
                        validator: (value) {
                          RegExp passRegEx = RegExp(
                              r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#$&*~]).{8,}$');
                          if (value == null || value.isEmpty) {
                            return 'Please Fill The Password.';
                          } else if (!passRegEx.hasMatch(value)) {
                            return "Your Password must Contain.\n At-least 1 Uppercase Character.\n At-least 1 Lowercase Character.\n At-least 1 Number.\n At-least 1 Special Character.";
                          } else {
                            return null;
                          }
                        },
                        obscureText: !isPassVisible,
                        controller: passController,
                        decoration: mFiedlDecor(isPassField: true,
                            hint: 'Password',
                            labelText: 'Password',
                            isPassVisible: isPassVisible,
                            callBack: () {
                              isPassVisible = !isPassVisible;
                              sS(() {});
                            }),
                      ),
                ),
                SizedBox(height: 11,),
                StatefulBuilder(builder: (_, sS) =>
                    TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please Fill The Confirm Password.';
                        } else if (passController.text != value) {
                          return 'Your Confirm Password is not Matching To The Password';
                        } else {
                          return null;
                        }
                      },
                      controller: confirmPassController,
                      obscureText: !isPassVisible,
                      decoration: mFiedlDecor(isPassField: true,
                          hint: 'Confirm Password',
                          labelText: 'Confirm Password',
                          callBack: () {
                            isPassVisible = !isPassVisible;
                            sS(() {});
                          },
                          isPassVisible: isPassVisible),
                    )),
                SizedBox(height: 11,),
                BlocConsumer<UserBloc,UserState>(
                  listener: (_,state){

                    if(state is UserLoadingState){
                      isLoading = true;
                    }
                    if(state is UserFailureState){
                      isLoading = false;
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.errorMsg),backgroundColor: Colors.red,));
                    }
                    if(state is UserSuccessState){
                      isLoading = false;
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Account Created Successfully'),backgroundColor: Colors.green,));
                      Navigator.pop(context);
                    }

                  },
                  builder: (context,state){
                   return SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(onPressed: () {
                        if (formState.currentState!.validate()) {
                          // do the work
                          context.read<UserBloc>().add(UserSignUpEvent(
                              newUser: UserModel(
                                  name: nameController.text,
                                  email: emailController.text,
                                  createdAt: DateTime.now().microsecondsSinceEpoch,
                                  bal: 0,
                                  budget: 0,
                                  mobNo: mobController.text,
                                  pass: passController.text)));
                        }

                      },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pink.shade200,
                            foregroundColor: Colors.white,
                          ),
                          child: isLoading ? Row(
                            children: [
                              CircularProgressIndicator(color: Colors.white,),
                              SizedBox(width: 20,),
                              Text('Signing Up...')
                            ],
                          ) : Text('Sign Up', style: TextStyle(fontSize: 21),)),
                    );
                  }

                ),
                SizedBox(height: 8,),
                Center(
                  child: InkWell(
                    onTap: () =>
                        Navigator.pushNamed(context, AppRoutes.LOGIN_PAGE),
                    child: Text.rich(TextSpan(
                        text: 'Already have an Account',
                        children: [
                          TextSpan(
                              text: 'Login now.',
                              style: TextStyle(fontWeight: FontWeight.bold,
                                  color: Colors.pink.shade200)
                          )
                        ]
                    )),
                  ),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}