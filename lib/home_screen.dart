import 'package:flutter/material.dart';
import 'package:foodapp/all_baryani_screen.dart';
import 'package:foodapp/all_burgers_screen.dart';
import 'package:foodapp/widgets/mybutton.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Screen', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            //phla button , all burgers button
            Mybutton(
              buttonColor: Colors.deepPurpleAccent,
              buttonText: 'All Burger Screen',
              buttonTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AllBurgersScreen()),
                );
              },
            ),
            // sizedbox dono button ky drmyan space dene kyliye
            SizedBox(height: 40),
            Mybutton(
              buttonColor: Colors.pink,
              buttonText: 'All Baryani Screen',
              buttonTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AllBaryaniScreen()),
                );
              },
            ),
            // dosra button , all baryani screen
          ],
        ),
      ),
    );
  }
}
