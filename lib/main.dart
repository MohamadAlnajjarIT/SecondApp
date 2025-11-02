import "package:flutter/material.dart";

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Second App',
      home: Home(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyTextField extends StatelessWidget {
  Function(String) f; // hold a variable function

  String hint; // holds the hintText of the TextField

  MyTextField({required this.hint, required this.f, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300.0,
      height: 50.0,

      child: TextField(
        style: const TextStyle(fontSize: 18.0),

        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          hintText: hint,
        ),

        onChanged: (text) {
          f(text);
        }, // call the variable function
      ),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String _text = "";
  double _x = -1, _y = -1;

  void updateText() {
    setState(() {
      if (_x == -1 || _y == -1) {
        _text = "Please fill all fields";
      } else {
        _text = (_x + _y).toString();
      }
    });
  }

  void updateY(String y) {
    setState(() {
      if (y.trim() == '') {
        _y = -1;
      } else {
        _y = double.parse(y);
      }
    });
  }

  void updateX(String x) {
    setState(() {
      if (x.trim() == '') {
        _x = -1;
      } else {
        _x = double.parse(x);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        titleTextStyle: TextStyle(color: Colors.white),
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text('Sum: $_text', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            MyTextField(hint: 'Enter X', f: updateX),
            const SizedBox(height: 20),
            MyTextField(hint: 'Enter Y', f: updateY),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                updateText();
              },
              child: Text('SUM', style: TextStyle(fontSize: 24.0)),
            ),
          ],
        ),
      ),
    );
  }
}
