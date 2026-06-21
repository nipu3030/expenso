
import 'dart:io';
import 'package:expenso/data/local/models/expense_model.dart';
import 'package:expenso/data/local/models/user_model.dart';
import 'package:expenso/domain/constants/app_constants.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  DBHelper._();

  static DBHelper getInstance() => DBHelper._();

  Database? mDB;
  static const String DB_NAME = 'expense';
  static const String TABLE_USER = 'user';
  static const String COLUMN_USER_ID = 'u_id';
  static const String COLUMN_USER_NAME = 'u_name';
  static const String COLUMN_USER_EMAIL = 'u_email';
  static const String COLUMN_USER_CREATED_AT = 'u_created_at';
  static const String COLUMN_USER_PASSWORD = 'u_password';
  static const String COLUMN_USER_MOBILE = 'u_mobile';
  static const String COLUMN_USER_BAL = 'u_bal';
  static const String COLUMN_USER_BUDGET = 'u_budget';


  static const String TABLE_EXPENSE = 'expense';
  static const String COLUMN_EXPENSE_ID = 'e_id';
  static const String COLUMN_EXPENSE_TITLE = 'e_title';
  static const String COLUMN_EXPENSE_REMARK = 'e_remark';
  static const String COLUMN_EXPENSE_CREATED_AT = 'e_created_at';
  static const String COLUMN_EXPENSE_CAT_ID = 'e_cat_id';
  static const String COLUMN_EXPENSE_TYPE = 'e_type'; // 0 -> Debit , 1 -> Credit
  static const String COLUMN_EXPENSE_AMT = 'e_amt';


  Future<Database> initDB() async {
    mDB ??= await openDB();
    return mDB!;
  }

  Future<Database> openDB() async {
    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path, DB_NAME);
    return await openDatabase(dbPath, version: 1, onCreate: (db, version) {
      db.execute(
          "create table $TABLE_USER ( $COLUMN_USER_ID integer primary key autoincrement, $COLUMN_USER_NAME text, $COLUMN_USER_EMAIL text, $COLUMN_USER_CREATED_AT text, $COLUMN_USER_MOBILE text, $COLUMN_USER_PASSWORD text, $COLUMN_USER_BAL real, $COLUMN_USER_BUDGET real) ");
      db.execute("create table $TABLE_EXPENSE ( $COLUMN_EXPENSE_ID integer primary key autoincrement, $COLUMN_EXPENSE_TITLE text, $COLUMN_EXPENSE_REMARK text, $COLUMN_EXPENSE_CREATED_AT text, $COLUMN_EXPENSE_AMT real, $COLUMN_EXPENSE_CAT_ID integer, $COLUMN_EXPENSE_TYPE integer, $COLUMN_USER_ID integer) ");
    });
  }

  //events
  // SignUp user
  // 1 -> user created
  // 2 -> email already exist
  // 3 - > can't create user
 Future<int> signUpUser({required UserModel newUser}) async {
    Database db = await initDB();
    bool isEmailExists = await isEmailAlreadyExists(email: newUser.email);
    if(isEmailExists){
      return 2;
    } else {
      int rowsEffected = await db.insert(TABLE_USER, newUser.toMap());
      if(rowsEffected>0){
        return 1;
      } else{
        return 3;
      }
    }
 }

  // check if user exists
  Future<bool> isEmailAlreadyExists({required String email}) async {
    Database db = await initDB();
    List<Map<String,dynamic>> results = await db.query(TABLE_USER,where: '$COLUMN_USER_EMAIL =  ?',whereArgs: [email]);
    return results.isNotEmpty;
  }


 // Login Usee
 // 1 -> Login Successful
// 2 -> invalid email
// 3 -> invalid password
 Future<int> logInUser({required String email,required String pass}) async {
    Database db = await initDB();
    bool isEmailCorrect = await isEmailAlreadyExists(email: email);

    if(isEmailCorrect){
      List<Map<String,dynamic>> mData = await db.query(TABLE_USER,where: "$COLUMN_USER_EMAIL = ? and $COLUMN_USER_PASSWORD = ?",whereArgs: [email,pass]);
      if(mData.isNotEmpty){
        int userId = mData[0][COLUMN_USER_ID];
        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setInt(AppConstants.PREFS_USER_ID, userId);
        return 1;  //Login Successful
      }else{
        return 3; // invalid Password
      }
    } else{
      return 2;  // invalid Email
    }
 }

  Future<UserModel> getUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
   int uid = await  prefs.getInt(AppConstants.PREFS_USER_ID) ?? 0;

    Database db = await initDB();
   var mData = await db.query(TABLE_USER,where: '$COLUMN_USER_ID = ?',whereArgs: [uid]);
   return UserModel.fromMap(mData[0]);
 }


 // Expense

// Add Expense
 Future<bool> addExpense({required ExpenseModel newExpense}) async {
    var db = await initDB();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int uid = prefs.getInt(AppConstants.PREFS_USER_ID) ?? 0;
    newExpense.uid = uid;
    
    int rowsEffected = await db.insert(TABLE_EXPENSE, newExpense.toMap());
    return rowsEffected>0;
 }

 // Fetch Expense
 Future<List<ExpenseModel>> fetchExpense()async{
    var db = await initDB();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int uid = await prefs.getInt(AppConstants.PREFS_USER_ID) ?? 0;
    List<Map<String,dynamic>> mData = await db.query(TABLE_EXPENSE,where: '$COLUMN_USER_ID = ?',whereArgs: ['$uid']);
    List<ExpenseModel> allExpense = [];
    
    for(Map<String,dynamic> eachMap in mData){
      allExpense.add(ExpenseModel.fromMap(eachMap));
    }
    return allExpense;
 }


}