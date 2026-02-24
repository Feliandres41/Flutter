

import 'package:flutter/material.dart';
int contador=0;
class PantallaContador extends StatefulWidget{
  const PantallaContador({super.key});

  @override
  State<PantallaContador> createState() => _PantallaContadorState();
}

class _PantallaContadorState extends State<PantallaContador> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
            centerTitle: true,
            title: Text('Pantalla contador'),
        ),
        body:Center(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                    Image.network('https://cdn.pixabay.com/animation/2023/02/23/23/26/23-26-34-644_512.gif',
                    width: 300,),
                    Text('contador',style: TextStyle(fontSize: 30),),
                    Text('$contador',style: TextStyle(fontSize: 30),)
                ],
            ),
        ),
        bottomNavigationBar: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
                FloatingActionButton(
                    heroTag: 'btnRestar',
                    onPressed: () {
                        if (contador>0){
                            contador-=3;
                        }
                        setState(() {

                        });
                    },child: Icon(Icons.remove),
                ),
                FloatingActionButton(
                    heroTag: 'btnBorrar',
                    onPressed: () {
                      contador=0;
                      setState(() {

                      });
                    },child: Icon(Icons.delete),
                ),
                FloatingActionButton(
                    heroTag: 'btnSumar',
                    onPressed: () {
                      contador+=3;
                      setState(() {

                      });
                    },child: Icon(Icons.add),
                )
            ],
        ),
    );
  }
}
