import 'package:app1/pantallas/pantalla_contador.dart';
import 'package:app1/pantallas/pantalla_imagenes.dart';
import 'package:app1/pantallas/pantalla_inicial.dart';
import 'package:app1/pantallas/pantalla_uno.dart';
import 'package:flutter/material.dart';

class Rutas {
      static const initialRoute = '/';
    static Map<String,WidgetBuilder> router={
        '/': (context)=> const PantallaInicial(),
        '/uno':(context)=> const PantallaUno(),
        '/contador':(context) => const PantallaContador(),
        '/imagenes':(context) => const PantallaImagenes()
    };
}
