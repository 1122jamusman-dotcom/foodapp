import 'package:flutter/material.dart';
import 'package:foodapp/widgets/product_card.dart';

class AllBaryaniScreen extends StatelessWidget {
  AllBaryaniScreen({super.key});
  final List data = [
    {
      'picture': 'images/img_1.png',
      'title': 'Banana',
      'subtitle': 'food item',
      'price': '300',
    },
    {
      'picture': 'images/img_1.png',
      'title': 'Banana',
      'subtitle': 'food item',
      'price': '300',
    },
    {
      'picture': 'images/img_1.png',
      'title': 'Banana',
      'subtitle': 'food item',
      'price': '300',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'All Baryani Screen',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          Flexible(
            child: GridView.builder(
              itemCount: data.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemBuilder: (context, index) {
                return ProductCard(
                  image: data[index]['picture'],
                  price: data[index]['title'],
                  subTitle: data[index]['subtitle'],
                  title: data[index]['price'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
