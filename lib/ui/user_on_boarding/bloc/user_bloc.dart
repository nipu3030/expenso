import 'dart:math';

import 'package:expenso/data/local/helpers/db_helper.dart';
import 'package:expenso/data/local/models/user_model.dart';
import 'package:expenso/ui/user_on_boarding/bloc/user_event.dart';
import 'package:expenso/ui/user_on_boarding/bloc/user_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBloc extends Bloc<UserEvent,UserState> {

  DBHelper dbHelper;
  UserBloc({required this.dbHelper}) : super(UserInitialState()){

    on<UserSignUpEvent>((event,emit) async{
      emit(UserLoadingState());

      int checkValue = await dbHelper.signUpUser(newUser: event.newUser);
      if(checkValue==1){
        emit(UserSuccessState());
      } else if(checkValue==2){
      emit(UserFailureState(errorMsg: 'Email Already Exists'));
    } else {
        emit(UserFailureState(errorMsg: 'Something Went Wrong.!!'));
      }
    });

    on<UserLogInEvent>((event,emit) async {
      int checkValue = await dbHelper.logInUser(email: event.email, pass: event.pass);
      if(checkValue==1){
        emit(UserSuccessState());
      }else if(checkValue==2){
        emit(UserFailureState(errorMsg: 'Invalid Email.!!!'));
      } else {
        emit(UserFailureState(errorMsg: 'Invalid Password.!!!'));
      }
    });

    on<UserDataEvent>((event,emit) async {
      emit(UserLoadingState());

      UserModel? user = await dbHelper.getUserData();
      emit(UserDataState(newUser: user))
      ;
    }
    );


  }

}