import 'package:flutter/material.dart';
import 'inicio.dart';
import 'capturaproductos.dart';
import 'verproductos.dart';

void main() => runApp(DivineBeautyApp());

class DivineBeautyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Divine Beauty',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // CORRECCIÓN: Se agregó '0x' antes del código hexadecimal
        primaryColor: const Color(0xFFFF8A7B1), 
        scaffoldBackgroundColor: const Color(0xFFFFF5F7), 
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF8BBD0),
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFF06292), 
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => Inicio(),
        '/captura': (context) => CapturaProductos(),
        '/ver': (context) => VerProductos(),
      },
    );
  }
}