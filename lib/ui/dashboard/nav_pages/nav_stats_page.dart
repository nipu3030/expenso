import 'package:flutter/material.dart';

class NavStatsPage extends StatelessWidget {
  const NavStatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        centerTitle: false,
        title: Text('Statistic',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.only(left: 21,top: 20,right: 20),
              height: 130,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0xff6674D3),
                borderRadius: BorderRadius.circular(21)
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total expense',style: TextStyle(fontSize: 18,color: Colors.white,fontWeight: FontWeight.w500),),
                      Icon(Icons.message,color: Colors.white,)
                    ],
                  ),
                //  SizedBox(height: 10,),
                  Text.rich(
                      TextSpan(text: '\$3,734 ',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color: Colors.white),
                  children: [
                    TextSpan(text: '/\$4000 per month',style: TextStyle(fontSize: 16,fontWeight: FontWeight.normal,color: Colors.purple.shade50))
                  ]
                  )),
                ],
              ),
            ),
            SizedBox(height: 40,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Expense Breakdown',style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold),),
                Text('PopUp Menu')
              ],
            ),
            SizedBox(height: 5,),
            Text('Limit \$900/ week',style: TextStyle(fontSize: 20,fontWeight: FontWeight.normal),),
            SizedBox(height: 20,),
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.yellow,
                borderRadius: BorderRadius.circular(8)
              ),
              child: Center(child: Text('Graph',style: TextStyle(fontSize: 30,color: Colors.red),),),
            ),
            SizedBox(height: 25,),
            Text('Spending Details',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
            Text('Your expenses are divided into 6 categories',style: TextStyle(fontSize: 16),),
            SizedBox(height: 10,),
            Container(
              height: 60,
              width: double.infinity,
              color: Colors.red,
            ),
            SizedBox(height: 10,),

          ],
        ),
      ),
    );
  }
}
