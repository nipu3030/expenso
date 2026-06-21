import 'package:expenso/data/local/helpers/db_helper.dart';
import 'package:expenso/data/local/models/expense_model.dart';
import 'package:expenso/data/local/models/filter_expense_model.dart';
import 'package:expenso/ui/dashboard/bloc/expense_event.dart';
import 'package:expenso/ui/dashboard/bloc/expense_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  DBHelper dbHelper;


  ExpenseBloc({required this.dbHelper}) : super(ExpenseInitialState()) {
    on<AddExpenseEvent>((event, emit) async {
      emit(ExpenseLoadingState());

      bool isAdded = await dbHelper.addExpense(newExpense: event.newModel);
      if (isAdded) {
        List<ExpenseModel> allExpense = await dbHelper.fetchExpense();
        emit(ExpenseLoadedState(expenses: filterExpense(allExp: allExpense)));
      } else {
        emit(ExpenseFailureState(errorMsg: 'Something Went Wrong!'));
      }
    });

    on<FetchExpenseEvent>((event, emit) async {
      emit(ExpenseLoadingState());
      List<ExpenseModel> allExpense = await dbHelper.fetchExpense();
      emit(ExpenseLoadedState(expenses: filterExpense(allExp: allExpense,filterType: event.filterType)));
    });
  }

  // 0 - Date Wise
  // 1 - Month Wise
  // 2 - year Wise
  // 3 - Category Wise
  List<FilterExpenseModel> filterExpense({required List<ExpenseModel> allExp,int filterType = 0}) {
    List<FilterExpenseModel> mFilterExp = [];

   if(filterType<3){
     // Date, Month, Year Wise

     //date format
     DateFormat df = DateFormat.yMMMMEEEEd();

     if(filterType==1){
       //month format
       DateFormat df = DateFormat.yMMMM();
     } else if(filterType==2){
       //year format
       DateFormat df = DateFormat.y();
     }
     // Step 1 = Get All Unique Dates
     List<String> uniqueDates = [];

     for (ExpenseModel eachExp in allExp) {
       String expDate = df.format(
           DateTime.fromMillisecondsSinceEpoch(eachExp.expCreatedAt));

       if (!uniqueDates.contains(expDate)) {
         uniqueDates.add(expDate);
       }
     }

     for (String eachDate in uniqueDates) {
       num eachDateAmt = 0;
       List<ExpenseModel> eachDayExp = [];

       for (ExpenseModel eachExp in allExp) {
         String expDate = df.format(
             DateTime.fromMillisecondsSinceEpoch(eachExp.expCreatedAt));

         if (eachDate == expDate) {
           eachDayExp.add(eachExp);

           if (eachExp.expType == 0) {
             eachDateAmt -= eachExp.amount; // Debit
           } else {
             eachDateAmt += eachExp.amount; // Credit

           }
         }
       }
       mFilterExp.add(FilterExpenseModel(title: eachDate,
           expenses: eachDayExp, totalAmt: eachDateAmt));
     }

   } else{
     // cat wise
   }

    return mFilterExp;
  }
}