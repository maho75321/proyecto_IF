import 'package:flutter/material.dart';

class Emergencia extends StatelessWidget {

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(title: Text("Emergencia")),

      body: Center(

        child: Column(

          mainAxisAlignment:MainAxisAlignment.center,

          children:[

            Icon(Icons.call,size:100,color:Colors.red),

            SizedBox(height:20),

            Text("Bomberos: 116",style:TextStyle(fontSize:20)),
            Text("Policía: 105",style:TextStyle(fontSize:20)),
            Text("Ambulancia: 106",style:TextStyle(fontSize:20)),

          ],
        ),
      ),
    );
  }
}