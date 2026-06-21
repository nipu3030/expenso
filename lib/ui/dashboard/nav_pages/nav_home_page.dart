import 'dart:math';

import 'package:expenso/data/local/models/cat_model.dart';
import 'package:expenso/data/local/models/expense_model.dart';
import 'package:expenso/data/local/models/filter_expense_model.dart';
import 'package:expenso/domain/constants/app_constants.dart';
import 'package:expenso/ui/dashboard/bloc/expense_bloc.dart';
import 'package:expenso/ui/dashboard/bloc/expense_event.dart';
import 'package:expenso/ui/dashboard/bloc/expense_state.dart';
import 'package:expenso/ui/user_on_boarding/bloc/user_bloc.dart';
import 'package:expenso/ui/user_on_boarding/bloc/user_event.dart';
import 'package:expenso/ui/user_on_boarding/bloc/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NavHomePage extends StatefulWidget {
  const NavHomePage({super.key});

  @override
  State<NavHomePage> createState() => _NavHomePageState();
}

class _NavHomePageState extends State<NavHomePage> {

  List<String> mFilterType = [
    'Date-Wise',
    'Month-Wise',
    'Year-Wise',
    'Category-Wise'
  ];

  int selectedFilterTypeIndex = 0;


  @override
  void initState() {
    context.read<UserBloc>().add(UserDataEvent());
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Row(
            children: [
              FlutterLogo(),
              SizedBox(width: 10,),
              Text('Monety',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)
            ],
          ),
          actionsPadding: EdgeInsetsGeometry.only(right: 20),
          actions: [Icon(Icons.search)],
        ),
        body:  BlocBuilder<ExpenseBloc,ExpenseState>(builder: (context,state){
          if(state is ExpenseLoadingState){
            return Center(child: CircularProgressIndicator(color: Colors.pink.shade100,),);
          }
          if(state is ExpenseLoadedState){
            List<FilterExpenseModel> allExp = state.expenses;

            return allExp.isNotEmpty ? Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: ListView(
               // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(
                      leading: CircleAvatar(
                        radius: 20,
                        child: FlutterLogo(),
                      ),
                      title: Text('Morning'),
                      subtitle: BlocBuilder<UserBloc,UserState>(builder: (context,state){
                        if(state is UserDataState){
                          return Text(state.newUser.name);
                        }
                        return Text('');
                      }),
                    trailing: DropdownMenu(dropdownMenuEntries: List.generate(mFilterType.length, (index){
                      return DropdownMenuEntry(value: index, label: mFilterType[index]);
                    },),onSelected: (mIndex){
                      selectedFilterTypeIndex = mIndex!;
                      context.read<ExpenseBloc>().add(FetchExpenseEvent(filterType: selectedFilterTypeIndex));
                    },label: Text('Filter'),initialSelection: 0,),
                  ),
                  SizedBox(height: 15,),
                  Container(
                    padding: EdgeInsets.all(20),
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xff6674D3),
                      borderRadius: BorderRadius.circular(21),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Expense total',style: TextStyle(fontSize: 20,color: Colors.white),),
                        SizedBox(height: 4,),
                        Text('\$3,734',style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold,color: Colors.white),),
                        SizedBox(height: 5,),
                        Row(
                          children: [
                            Container(height: 30,
                              width: 80,
                              decoration: BoxDecoration(
                                  color: Colors.orange,
                                  borderRadius: BorderRadius.circular(8)
                              ),
                              child: Center(child: Text('+\$250',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: Colors.white),)),
                            ),
                            SizedBox(width: 10,),
                            Text('than last month',style: TextStyle(color: Color(0xffffffff)),)
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 15,),
                  Text('Expense List',style: TextStyle(fontSize: 25,color: Color(0xff000000),fontWeight: FontWeight.bold),),
                  SizedBox(height: 15,),
                  SizedBox(
                    height: 500,
                    child: ListView.builder(
                      itemCount: allExp.length,
                      itemBuilder: (_,index){
                        return Container(
                              padding: EdgeInsets.all(11),
                              margin: EdgeInsets.all(11),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(11),
                                border: Border.all(
                                  width: 1.5,
                                  color: Colors.black12
                                )
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(allExp[index].title,style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold
                                      ),),

                                      Text("₹ ${allExp[index].totalAmt}",style: TextStyle(fontSize: 16,color: Colors.black,fontWeight: FontWeight.bold),)
                                    ],
                                  ),
                                  SizedBox(
                                    height: 7,
                                  ),
                                  Divider(
                                    color: Colors.black12,
                                    thickness: 2,
                                  ),
                                  SizedBox(
                                    height: 7,
                                  ),
                                  SizedBox(
                                    child: ListView.builder(
                                      physics: NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemBuilder: (_,childIndex){
                                        ExpenseModel eachExp = allExp[index].expenses[childIndex];

                                        CatModel currCatModel = AppConstants.mCategories.firstWhere((eachCat){
                                          return eachCat.id == eachExp.catId;
                                        });
                                        return ListTile(

                                          leading: Container(
                                            height: 50,
                                            width: 50,
                                            decoration: BoxDecoration(
                                              color: Colors.primaries[Random().nextInt(Colors.primaries.length)],
                                              borderRadius: BorderRadius.circular(11)
                                            ),
                                            child: Center(child: Image.asset(currCatModel.imgPath,height: 30,width: 30,),),
                                          ),
                                          title: Text(eachExp.title),
                                          subtitle: Text(eachExp.remark),
                                          trailing: Text('₹ ${eachExp.amount}'),
                                        );
                                      },
                                      itemCount: allExp[index].expenses.length,
                                    ),
                                  )
                                ],
                              ),
                            );
                      },
                    ),
                  ),
                ],
              ),
            ) : Center(child: Text('No Expenses Yet!'),);
          }
          if(state is ExpenseFailureState){
            return Text(state.errorMsg);
          }
         return Container();
        }),
        );
  }
}
