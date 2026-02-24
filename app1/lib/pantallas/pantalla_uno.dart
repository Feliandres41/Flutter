import 'package:flutter/material.dart';

class PantallaUno extends StatelessWidget{
  const PantallaUno({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: Text('Pantalla uno'),
            leading: IconButton(
                icon: Icon(Icons.home),
                onPressed: () {
                  Navigator.pop(context);
                },
            )
        ),

    );
  }
}
