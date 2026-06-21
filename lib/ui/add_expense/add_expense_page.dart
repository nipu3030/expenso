import 'package:expenso/data/local/models/expense_model.dart';
import 'package:expenso/domain/constants/app_constants.dart';
import 'package:expenso/domain/ui_helper/input_decoration.dart';
import 'package:expenso/ui/dashboard/bloc/expense_bloc.dart';
import 'package:expenso/ui/dashboard/bloc/expense_event.dart';
import 'package:expenso/ui/dashboard/bloc/expense_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class AddExpensePage extends StatelessWidget {
  var titleController = TextEditingController();
  var remarkController = TextEditingController();
  var amtController = TextEditingController();

  List<String> expenseType = ['Debit', 'Credit'];
  int selectedExpenseType = 0;

  int selectedCatIndex = -1;

  DateTime selectedDate = DateTime.now();
  DateFormat df = DateFormat.yMMMEd();

  var validateExpense = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Expense Page')),
      body: Form(
        key: validateExpense,
        child: Padding(
          padding: EdgeInsets.all(11),
          child: Column(
            children: [
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please Fill The Title';
                  } else {
                    return null;
                  }
                },
                controller: titleController,
                decoration: mFiedlDecor(
                  hint: 'Expense Title',
                  labelText: 'Title',
                ),
              ),
              SizedBox(height: 11),
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please Fill The Remark';
                  } else {
                    return null;
                  }
                },
                controller: remarkController,
                decoration: mFiedlDecor(
                  hint: 'Enter Remark',
                  labelText: 'Remark',
                ),
              ),
              SizedBox(height: 11),
              TextFormField(
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')), // केवल अंक और अधिकतम 2 दशमलव स्थान की अनुमति दें
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please Fill The Amount.';
                  } else {
                    return null;
                  }
                },
                keyboardType: TextInputType.number,
                controller: amtController,
                decoration: mFiedlDecor(
                  hint: 'Enter Amount',
                  labelText: 'Amount',
                ),
              ),
              SizedBox(height: 11),
              DropdownMenu(
                dropdownMenuEntries: List.generate(expenseType.length, (index) {
                  return DropdownMenuEntry(
                    value: index,
                    label: expenseType[index],
                  );
                }),
                initialSelection: selectedExpenseType,
                label: Text('Type'),
                width: double.infinity,
                inputDecorationTheme: InputDecorationTheme(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(21),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(21),
                    borderSide: BorderSide(
                      color: Colors.pink.shade100,
                      width: 2,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(21),
                  ),
                ),
              ),
              SizedBox(height: 11),
              StatefulBuilder(
                builder: (context, sS) {
                  return InkWell(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (_) {
                          return Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 20,
                            ),
                            child: GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                  ),
                              itemBuilder: (context, index) {
                                return InkWell(
                                  onTap: () {
                                    selectedCatIndex = index;
                                    sS(() {});
                                    Navigator.pop(context);
                                  },
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset(
                                        AppConstants.mCategories[index].imgPath,
                                        height: 70,
                                        width: 70,
                                      ),
                                      Text(
                                        AppConstants.mCategories[index].name,
                                      ),
                                    ],
                                  ),
                                );
                              },
                              itemCount: AppConstants.mCategories.length,
                            ),
                          );
                        },
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      height: 55,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(21),
                        border: Border.all(width: 2),
                        color: Colors.white,
                      ),
                      child: Center(
                        child: selectedCatIndex >= 0
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    AppConstants
                                        .mCategories[selectedCatIndex]
                                        .imgPath,
                                    height: 40,
                                    width: 40,
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    ' - ${AppConstants.mCategories[selectedCatIndex].name}',
                                    style: TextStyle(fontSize: 15),
                                  ),
                                ],
                              )
                            : Text(
                                'Choose a Category',
                                style: TextStyle(fontSize: 15),
                              ),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 11),
              StatefulBuilder(
                builder: (context, sS) {
                  return InkWell(
                    onTap: () async {
                      DateTime? date = await showDatePicker(
                        context: context,
                        firstDate: DateTime.now().subtract(Duration(days: 730)),
                        lastDate: DateTime.now(),
                        initialDate: selectedDate
                      );
                      if (date != null) {
                        selectedDate = date;
                        sS(() {});
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      height: 55,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(21),
                        border: Border.all(width: 2),
                        color: Colors.white,
                      ),
                      child: Center(
                        child: Text(df.format(selectedDate)),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 11),
              BlocListener<ExpenseBloc,ExpenseState>(listener: (context,state){
                if(state is ExpenseLoadedState){
                  Navigator.pop(context);
                }
               if(state is ExpenseFailureState){
                 ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.errorMsg)));
               }
              },
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      if (validateExpense.currentState!.validate()) {
                        if (selectedCatIndex >= 0) {
                          context.read<ExpenseBloc>().add(
                            AddExpenseEvent(
                              newModel: ExpenseModel(
                                title: titleController.text,
                                remark: remarkController.text,
                                expCreatedAt: selectedDate.millisecondsSinceEpoch,
                                amount: num.parse(amtController.text),
                                catId: AppConstants.mCategories[selectedCatIndex].id,
                                expType: selectedExpenseType,
                              ),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Select A Category.')),
                          );
                        }
                      }
                    },
                    child: Text('Add'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink.shade200,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
