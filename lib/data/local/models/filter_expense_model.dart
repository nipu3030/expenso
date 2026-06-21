import 'package:expenso/data/local/models/expense_model.dart';

class FilterExpenseModel {
  String title;
  num totalAmt;
  List<ExpenseModel> expenses;

  FilterExpenseModel({required this.title,required this.expenses,required this.totalAmt});

}