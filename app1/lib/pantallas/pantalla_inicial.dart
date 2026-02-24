import 'package:flutter/material.dart';

List<Map<String,dynamic>> muestra=[
    {'img':'https://lh3.googleusercontent.com/H65Hxq0ooUCcwhoRGU-fwoXqrGS58mwa2vtr2ZfhGgJzMU0uYybOrZVBs8jydtR22TRC1k9XwDMD2xHB5BBU4IyXW7oH8PyCsq46uX6A42CmXP5GDZ2d',
    'Nombre': 'Imagenes',
    'Ruta': '/imagenes',
    'Icon': Icons.image},

    {'img':'https://cdn.pixabay.com/animation/2023/02/23/23/26/23-26-34-644_512.gif',
    'Nombre': 'Contador',
    'Ruta':'/contador',
    'Icon':Icons.add_alarm_rounded}

];

class PantallaInicial extends StatelessWidget{
  const PantallaInicial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            centerTitle: true,
            title: Text('Pantalla de inicio'),

        ),
        body: ListView.separated(
            itemBuilder: (context,index)=>
            ListTile(
                leading: Image.network(muestra[index]['img'],
                width: 50,),
                title: Text(muestra[index]['Nombre']),
                onTap:() {
                  Navigator.pushNamed(context, '${muestra[index]['Ruta']}');
                },

            ),
            separatorBuilder: (_,_)=>Divider(),
            itemCount: muestra.length),




    );
  }
}
