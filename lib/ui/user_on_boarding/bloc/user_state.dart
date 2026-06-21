import 'package:expenso/data/local/models/user_model.dart';

abstract class UserState {}

class UserInitialState extends UserState{}

class UserLoadingState extends UserState{}

class UserSuccessState extends UserState{
}

class UserFailureState extends UserState{
  String errorMsg;
  UserFailureState({required this.errorMsg});
}

class UserDataState extends UserState{
  UserModel newUser;
  UserDataState({required this.newUser});
}
