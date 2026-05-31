import 'package:flutter/material.dart';

class NavigatorApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Imperative Navigation',
      home: FirstPage(),

    );
  }

}


class FirstPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('First Page'),),
      body: Center(
        child: ElevatedButton(
          onPressed: (){
            Navigator.push(context,
            MaterialPageRoute(builder: (context) => SecondPage()),
            );
          },
        child: Text('Перейти на 2 экран')),
      ),
    );
  }

}
class SecondPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Second Page'),),
      body: Center(
        child: ElevatedButton(
          onPressed: (){
            Navigator.push(context,
            MaterialPageRoute(builder: (context) => ThirdPage()),
            );
          },
        child: Text('Перейти на 3 экран')),
      ),
    );
  }

}
class ThirdPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Third Page'),),
      body: Center(
        child: ElevatedButton(
          onPressed: (){
            Navigator.popUntil(context, (route) => route.isFirst);
          },
        child: Text('Вернуться на 1 экран')),
      ),
    );
  }

}

