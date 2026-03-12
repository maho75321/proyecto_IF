import 'package:flutter/material.dart';
import 'quemaduras.dart';
import 'cortes.dart';
import 'fracturas.dart';
import 'emergencia.dart';
import 'acerca.dart';

class Menu extends StatelessWidget {

  Widget boton(BuildContext context,String texto,IconData icono,Widget pagina){

    return Card(
      elevation:5,
      margin:EdgeInsets.symmetric(vertical:10),

      child: ListTile(
        leading: Icon(icono,size:30,color:Colors.red),
        title: Text(texto,style:TextStyle(fontSize:18)),
        trailing: Icon(Icons.arrow_forward),

        onTap:(){
          Navigator.push(
            context,
            MaterialPageRoute(builder:(context)=>pagina),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(
        title: Text("Primeros Auxilios"),
      ),

      body: Padding(
        padding: EdgeInsets.all(15),

        child: ListView(
          children: [

            boton(context,"Quemaduras",Icons.local_fire_department,Quemaduras()),
            boton(context,"Cortes",Icons.healing,Cortes()),
            boton(context,"Fracturas",Icons.accessibility_new,Fracturas()),
            boton(context,"Emergencia",Icons.call,Emergencia()),
            boton(context,"Acerca de",Icons.info,Acerca()),

          ],
        ),
      ),
    );
  }
}