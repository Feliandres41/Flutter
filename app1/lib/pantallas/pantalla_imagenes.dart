import 'package:flutter/material.dart';

List<Map<String,dynamic>> imagenes=[
    {
        'Titulo':'Animales',
        'Tipo':[
            {
                'Nombre':'Gato',
                'Img':'https://static.vecteezy.com/system/resources/thumbnails/047/493/988/small/hairy-fluffy-cat-playing-png.png',
            },
            {
                'Nombre':'Perro',
                'Img':'https://static.vecteezy.com/system/resources/thumbnails/044/279/923/small/dog-on-isolated-background-png.png'
            },
            {
                'Nombre':'Paloma',
                'Img':'https://photoshop-kopona.com/uploads/posts/2019-04/1555481046_pigeon-22.jpg',
            }
            ]
    },
    {
        'Titulo':'Carros',
        'Tipo':[
            {
                'Nombre':'Mazda',
                'Img':'https://w7.pngwing.com/pngs/14/137/png-transparent-2017-mazda6-2016-mazda6-car-2018-mazda-cx-5-red-trim-compact-car-sedan-driving.png'

            }
        ]
    }
];


class PantallaImagenes extends StatelessWidget{
  const PantallaImagenes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            centerTitle: true,
            title: Text('Pantalla de imagenes'),
        ),
        body: ListView.separated(
            itemBuilder: (context, index) =>
            ListTile(
                title: Column(
                    children: [
                        Center(

                            child: Text('${imagenes[index]['Titulo']}',style: TextStyle(fontSize: 21),),
                        ),
                        ListView.separated(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemBuilder: (context, i) =>
                            ListTile(
                                // title: Text('${imagenes[index]['Tipo'][i]['Nombre']}'),
                                // subtitle: Row(
                                //     children: [
                                //         Image.network(imagenes[index]['Tipo'][i]['Img'],
                                //         width: 200,
                                //         height: 200,
                                //           fit: BoxFit.cover,),

                                //     ],
                                // ),
                                title: Image.network(imagenes[index]['Tipo'][i]['Img'],
                                width: 150,
                                height: 150,),
                                subtitle: Text(imagenes[index]['Tipo'][i]['Nombre'],textAlign: TextAlign.center),
                            ),
                            separatorBuilder: (_ , _)=>Divider(),
                            itemCount: imagenes[index]['Tipo'].length
                            )
                    ],
                ),

            ),
            separatorBuilder: (_ , _)=>Divider(),
            itemCount: imagenes.length),
    );
  }
}
