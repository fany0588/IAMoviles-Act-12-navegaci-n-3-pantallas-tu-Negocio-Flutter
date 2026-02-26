import 'package:flutter/material.dart';
import 'package:myapp/Pantalla/carrito.dart';
import 'package:myapp/Pantalla/cuenta.dart';
import 'package:myapp/Pantalla/inicio.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const InicioScreen(),
        '/cuenta': (context) => const CuentaScreen(),
        '/carrito': (context) => const CarritoScreen(),
        

      },
    );
  }
}



