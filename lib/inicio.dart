import 'package:flutter/material.dart';

class Inicio extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Divine Beauty',
              style: TextStyle(fontSize: 40, color: Color(0xFFAD1457), fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 50),
            ElevatedButton.icon(
              icon: Icon(Icons.add_shopping_cart),
              label: Text("Capturar Productos"),
              onPressed: () => Navigator.pushNamed(context, '/captura'),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: Icon(Icons.view_list),
              label: Text("Ver Inventario"),
              onPressed: () => Navigator.pushNamed(context, '/ver'),
            ),
          ],
        ),
      ),
    );
  }
}