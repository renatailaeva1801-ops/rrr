import 'package:flutter/material.dart';

class ColculatorScreen extends StatefulWidget {
  @override
  ColculatorScreenState createState() => ColculatorScreenState();
}

class ColculatorScreenState extends State<ColculatorScreen> {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();
  double result = 0;

  double get firstValue => double.tryParse(firstController.text) ?? 0;
  double get secondValue => double.tryParse(secondController.text) ?? 0;

  void resetColculator() {
    setState(() {
      firstController.clear();
      secondController.clear();
      result = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: Text(
          "colculator",
          style: TextStyle(
            fontSize: 22,
            fontFamily: "haFont",
            fontWeight: FontWeight.w900,
          ),
        ),
        backgroundColor: Colors.purple,
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "images/cat-happy.gif",

              width: 200,
              height: 200,
              fit: BoxFit.cover,
            ),

            TextField(
              controller: firstController,
              keyboardType: TextInputType.number,
              style: TextStyle(color: Colors.purpleAccent),
              decoration: InputDecoration(
                labelText: "first number",
                labelStyle: TextStyle(
                  fontFamily: "haFont",
                  color: Colors.purple,
                ),
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 16),

            TextField(
              controller: secondController,
              keyboardType: TextInputType.number,
              style: TextStyle(color: Colors.purpleAccent),
              decoration: InputDecoration(
                labelText: "second number",
                labelStyle: TextStyle(
                  fontFamily: "haFont",
                  color: Colors.purple,
                ),
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                  ),

                  onPressed: () {
                    setState(() {
                      result = firstValue + secondValue;
                    });
                  },
                  child: Text(
                    "+",
                    style: TextStyle(fontSize: 24, color: Colors.black),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                  ),
                  onPressed: () {
                    setState(() {
                      result = firstValue - secondValue;
                    });
                  },
                  child: Text(
                    "-",
                    style: TextStyle(fontSize: 26, color: Colors.black),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                  ),
                  onPressed: () {
                    setState(() {
                      result = firstValue * secondValue;
                    });
                  },
                  child: Text(
                    "x",
                    style: TextStyle(fontSize: 24, color: Colors.black),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                  ),
                  onPressed: () {
                    setState(() {
                      if (secondValue == 0) {
                        result = 0;
                      } else {
                        result = firstValue / secondValue;
                      }
                    });
                  },
                  child: Text(
                    ".",
                    style: TextStyle(fontSize: 15, color: Colors.black),
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                  ),
                  onPressed: resetColculator,
                  child: Text(
                    "reset",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                      fontFamily: "haFont",
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.purple,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "result: $result",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: "haFont",
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
