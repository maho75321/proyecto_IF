import 'package:flutter/material.dart';

class Acerca extends StatelessWidget {

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(title: Text("Acerca de")),

      body: Padding(

        padding:EdgeInsets.all(20),

        child:Column(

          children:[

            Icon(Icons.info,size:100,color:Colors.red),

            SizedBox(height:20),

            Text(
              "Aplicación educativa de primeros auxilios.\n\nAutores: grupo Flutter",
              style:TextStyle(fontSize:18),
            )

          ],
        ),
      ),
    );
  }
}