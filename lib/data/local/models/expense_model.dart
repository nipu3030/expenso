import 'package:expenso/data/local/helpers/db_helper.dart';

class ExpenseModel {
  int? eid,uid;
  int  catId;
  String title, remark;
  num amount;
  int expType;
  int expCreatedAt;

  ExpenseModel({
    this.eid,
    this.uid,
    required this.title,
    required this.remark,
    required this.expCreatedAt,
    required this.amount,
    required this.catId,
    required this.expType
  });

  factory ExpenseModel.fromMap(Map<String, dynamic> map){
    return ExpenseModel(
        uid:  map[DBHelper.COLUMN_USER_ID],
        title: map[DBHelper.COLUMN_EXPENSE_TITLE],
        remark: map[DBHelper.COLUMN_EXPENSE_REMARK],
        expCreatedAt: int.parse(map[DBHelper.COLUMN_EXPENSE_CREATED_AT]),
        amount: map[DBHelper.COLUMN_EXPENSE_AMT],
        catId: map[DBHelper.COLUMN_EXPENSE_CAT_ID],
        expType: map[DBHelper.COLUMN_EXPENSE_TYPE]);
  }

  Map<String,dynamic> toMap(){
    return{
      DBHelper.COLUMN_USER_ID : uid,
      DBHelper.COLUMN_EXPENSE_TITLE : title,
      DBHelper.COLUMN_EXPENSE_REMARK : remark,
      DBHelper.COLUMN_EXPENSE_CREATED_AT : expCreatedAt.toString(),
      DBHelper.COLUMN_EXPENSE_AMT : amount,
      DBHelper.COLUMN_EXPENSE_TYPE : expType,
      DBHelper.COLUMN_EXPENSE_CAT_ID : catId
    };
  }

}