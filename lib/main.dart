import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
double radius = 0;
double heigth = 50;
double width = 50;
class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          children: <Widget>[
            Text(
              'radius ${radius.toStringAsFixed(1)}',
              style: TextStyle(
                fontSize: 18
              ),
            ),
            Slider(
              value: radius,
              max: 350,
              min: 0,
              onChanged: (newValue) {
                setState(() {
                  radius = newValue;
                });
              },
            ),
            Text(
              'height ${heigth.toStringAsFixed(1)}',
              style: TextStyle(
                  fontSize: 18
              ),
            ),
            Slider(
              value: heigth,
              max: 400,
              min: 20,
              onChanged: (newValue) {
                setState(() {
                  heigth = newValue;
                });
              },
            ),
            Text(
              'widht ${width.toStringAsFixed(1)}',
              style: TextStyle(
                  fontSize: 18
              ),
            ),
            Slider(
              value: width,
              max: 400,
              min: 20,
              onChanged: (newValue) {
                setState(() {
                  width = newValue;
                });
              },
            ),
            Container(
              width: width,
              height: heigth,
              decoration: BoxDecoration(
               color: Colors.red,
               borderRadius: BorderRadius.only(
                topRight: Radius.circular(radius),)
               )
            )
          ],
        ),
      ),
    );
  }
}
