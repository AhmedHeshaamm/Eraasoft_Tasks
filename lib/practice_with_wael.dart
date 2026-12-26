import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Profile",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w500,
            ),
          ),
          backgroundColor: Colors.blue,
        ),
        body: Container(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Hola, Amigo",
                  style: TextStyle(
                    color: Color(0xFF388E3C),
                    fontSize: 40,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 10),
                Image.network(
                  'https://cdn11.bigcommerce.com/s-w6fxwapwzi/images/stencil/1280x1280/products/2962/5922/2x3-spain-with-seal-flag-image__21796.1582737843.jpg?c=1',
                  width: 450,
                  height: 400,
                ),
              ],
            ),
        )
      )
    );
  }
}