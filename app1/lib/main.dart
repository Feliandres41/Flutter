

import 'package:app1/rutas/rutas.dart';
import 'package:flutter/material.dart';

void main(){
    runApp(Myapp());
}

class Myapp extends StatelessWidget{
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: Rutas.initialRoute,
        routes: Rutas.router
    );
  }
}
