import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:foodapp/widgets/product_card.dart';

class AllBurgersScreen extends StatelessWidget {
  AllBurgersScreen({super.key});
  final List data = [
    {
      'picture': 'images/img1.png',
      'title': 'Burger',
      'subtitle': 'holy chuckin',
      'price': '334',
    },
    {
      'picture': 'images/img1.png',
      'title': 'Burger',
      'subtitle': 'holy chuckin',
      'price': '334',
    },
    {
      'picture': 'images/img1.png',
      'title': 'Burger',
      'subtitle': 'holy chuckin',
      'price': '334',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('All burger Screen', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: GridView.builder(
        itemCount: data.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemBuilder: (context, index) {
          return ProductCard(
            title: data[index]['title'].toString(),

            price: data[index]['price'].toString(),

            image: data[index]['picture'].toString(),

            subTitle: data[index]['subttile'].toString(),
          );
        },
      ),
    );
  }
}
