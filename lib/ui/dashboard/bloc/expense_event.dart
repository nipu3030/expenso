import 'package:expenso/data/local/models/expense_model.dart';

abstract class ExpenseEvent{}

class AddExpenseEvent extends ExpenseEvent{
  ExpenseModel newModel;

  AddExpenseEvent({required this.newModel});
}
class FetchExpenseEvent extends ExpenseEvent{
  int filterType;
  FetchExpenseEvent({this.filterType = 0});
}