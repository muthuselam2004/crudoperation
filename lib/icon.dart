import 'package:flutter/material.dart';



class icon extends StatefulWidget {
  const icon({super.key});

  @override
  State<icon> createState() => _iconState();
}

class _iconState extends State<icon> {
  final int cartcount = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cart Badge Example')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              children: [
                Icon(
                  Icons.shopping_cart,
                  size: 60,
                  color: Colors.blue,
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: BoxConstraints(minWidth: 20, minHeight: 20),
                    child: Text(
                      '$cartcount',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              "Cart",
              style: TextStyle(
                fontSize: 20,
                color: Colors.blue,
              ),
            )
          ],
        ),
      ),
    );
  }
}
