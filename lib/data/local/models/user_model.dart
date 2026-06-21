import 'package:expenso/data/local/helpers/db_helper.dart';

class UserModel {
  int? id;
  int createdAt;
  String name, email, mobNo, pass;
  num bal, budget;

  UserModel({
    this.id,
    required this.name,
    required this.email,
    required this.createdAt,
    required this.bal,
    required this.budget,
    required this.mobNo,
    required this.pass,
  });

  //fromMap --- fetch
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
        id:  map[DBHelper.COLUMN_USER_ID],
        name: map[DBHelper.COLUMN_USER_NAME],
        email: map[DBHelper.COLUMN_USER_EMAIL],
        createdAt: int.parse(map[DBHelper.COLUMN_USER_CREATED_AT]),
        bal: map[DBHelper.COLUMN_USER_BAL],
        budget: map[DBHelper.COLUMN_USER_BUDGET],
        mobNo: map[DBHelper.COLUMN_USER_MOBILE],
        pass: map[DBHelper.COLUMN_USER_PASSWORD]);
  }
// toMap -- insert,update,delete
   Map<String,dynamic> toMap(){
    return{
      DBHelper.COLUMN_USER_NAME : name,
      DBHelper.COLUMN_USER_EMAIL : email,
      DBHelper.COLUMN_USER_MOBILE : mobNo,
      DBHelper.COLUMN_USER_PASSWORD : pass,
      DBHelper.COLUMN_USER_CREATED_AT : createdAt.toString(),
      DBHelper.COLUMN_USER_BUDGET : budget,
      DBHelper.COLUMN_USER_BAL : bal
    };
   }
}