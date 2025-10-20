import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ANIMATED COUNTER Demo',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: CounterScreen(),
    );
  }
}

class CounterScreen extends StatefulWidget {
  @override
  _CounterScreenState createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int counter = 0;
  double fontSize = 50;

  void incrementCounter() {
    setState(() {
      counter++;
      fontSize = 60;
    });
    _resetFontSize();
    _checkSnackbar();
  }

  void decrementCounter() {
    setState(() {
      counter--;
      fontSize = 60;
    });
    _resetFontSize();
    _checkSnackbar();
  }

  void resetCounter() {
    setState(() {
      counter = 0;
      fontSize = 60;
    });
    _resetFontSize();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Counter reset to 0'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _resetFontSize() {
    Future.delayed(Duration(milliseconds: 150), () {
      setState(() {
        fontSize = 50;
      });
    });
  }

  void _checkSnackbar() {
    if (counter == 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('🎉 Counter reached 10!'),
          duration: Duration(seconds: 1),
        ),
      );
    } else if (counter == -5) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('⚠️ Counter reached -5!'),
          duration: Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(title: Text('ANIMATED COUNTER'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Counter VaLue',
              style: TextStyle(fontSize: 22, color: Colors.orangeAccent),
            ),
            SizedBox(height: 20),
            TweenAnimationBuilder(
              tween: Tween<double>(begin: 50, end: fontSize),
              duration: Duration(milliseconds: 150),
              builder: (context, double size, child) {
                return Text(
                  '$counter',
                  style: TextStyle(
                      fontSize: size,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurpleAccent),
                );
              },
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: decrementCounter,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  child: Icon(Icons.remove, size: 30),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: resetCounter,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  child: Icon(Icons.refresh, size: 30),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: incrementCounter,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  child: Icon(Icons.add, size: 30),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
