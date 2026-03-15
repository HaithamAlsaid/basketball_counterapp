import 'package:flutter/material.dart';

void main() {
  runApp(Basketball_CounterApp());
}

class Basketball_CounterApp extends StatefulWidget
 {
  @override
  State<Basketball_CounterApp> createState() => _Basketball_CounterAppState();
}

class _Basketball_CounterAppState extends State<Basketball_CounterApp> {
  int TeamAPoints = 0;
  int TeamBPoints = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
       debugShowCheckedModeBanner:false, // لالغاء الخط اللي فوق كان علي الاسكرين
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.orange,
          title: Text('Points Counter'),
        ),
        body: Column(
          children: [
            SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  //column 1
                  children: [
                    Text('Team A', style: TextStyle(fontSize: 32)),
                    Text('$TeamAPoints', style: TextStyle(fontSize: 200)),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange, //لون خلفية الزرار
                        foregroundColor: Colors.black, //لون النص المكتوب
                        minimumSize: Size(150, 50),
                      ),
                      onPressed: () {
                        setState(() {
                          TeamAPoints++;
                        });
                      },
                      child: Text(
                        'Add 1 Point',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                    //  Spacer(flex: 1),// انفع برضو عاشن اعمل فراغ بين البوتينس مع بعض
                    SizedBox(height: 16), // عشان اعمل فراغ بين البوتن
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.black,
                        minimumSize: Size(150, 50),
                      ),
                      onPressed: () {
                        setState(() {
                          TeamAPoints = TeamAPoints + 2;
                        });
                      },
                      child: Text(
                        'Add 2 Point',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                    //  Spacer(flex: 1),
                    SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.black,
                        minimumSize: Size(150, 50),
                      ),
                      onPressed: () {
                        setState(() {
                          TeamAPoints = TeamAPoints + 3;
                        });
                      },
                      child: Text(
                        'Add 3 Point',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                    //  Spacer(flex: 12,),
                  ],
                ),

                //Divider
                SizedBox(
                  height: 500,
                  child: VerticalDivider(
                    color: Colors.green,

                    indent: 20,
                    //  endIndent: 1,
                    thickness: 1,
                  ),
                ),

                //column 2
                Column(
                  children: [
                    Text('Team B', style: TextStyle(fontSize: 32)),
                    Text('$TeamBPoints', style: TextStyle(fontSize: 200)),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange, //لون خلفية الزرار
                        foregroundColor: Colors.black, //لون النص المكتوب
                        minimumSize: Size(150, 50),
                      ),
                      onPressed: () {
                        setState(() {
                          TeamBPoints++;
                        });
                      },
                      child: Text(
                        'Add 1 Point',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                    // Spacer(flex: 1),
                    SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.black,
                        minimumSize: Size(150, 50),
                      ),
                      onPressed: () {
                        setState(() {
                          TeamBPoints += 2;
                        });
                      },
                      child: Text(
                        'Add 2 Point',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                    //  Spacer(flex: 1),
                    SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.black,
                        minimumSize: Size(150, 50),
                      ),
                      onPressed: () {
                        setState(() {
                          TeamBPoints += 3;
                        });
                      },
                      child: Text(
                        'Add 3 Point',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),

                    // Spacer(flex: 12,),
                  ],
                ),
              ],
            ),
            SizedBox(height: 100),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange, //لون خلفية الزرار
                foregroundColor: Colors.black, //لون النص المكتوب
                minimumSize: Size(150, 50),
              ),
              onPressed: () {
                setState(() {
                  TeamAPoints = 0;
                  TeamBPoints = 0;
                });
              },
              child: Text('Reset', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}
