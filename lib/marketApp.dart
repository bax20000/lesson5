import 'package:flutter/material.dart';
import 'package:lesson5/productListPage.dart';

class Marketapp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'MArket APP',
    home: ProductListPage(),
   );
  }

}