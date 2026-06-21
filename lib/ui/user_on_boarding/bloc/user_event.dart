import 'package:expenso/data/local/models/user_model.dart';


abstract class UserEvent{}

class UserSignUpEvent extends UserEvent{
  UserModel newUser;
  UserSignUpEvent({required this.newUser});
}

class UserLogInEvent extends UserEvent{
  String email,pass;
  UserLogInEvent({required this.pass, required this.email});
}

class UserDataEvent extends UserEvent{}

