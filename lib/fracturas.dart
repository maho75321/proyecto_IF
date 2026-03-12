import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Fracturas extends StatefulWidget {
  @override
  State<Fracturas> createState() => _FracturasState();
}

class _FracturasState extends State<Fracturas> {

  String texto = "";

  @override
  void initState(){
    super.initState();
    cargarTexto();
  }

  cargarTexto() async{

    String data = await rootBundle.loadString('assets/textos/fracturas.txt');

    setState(() {
      texto = data;
    });
  }

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(
        title: Text("Fracturas"),
      ),

      body: SingleChildScrollView(

        padding: EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Image.network(
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQi3t8bTH_LcNrABgF1POlYbrq4BcQvBBWOQ&s",
              height: 250,
              fit: BoxFit.cover,
            ),

            SizedBox(height: 20),

            Text(
              texto,
              style: TextStyle(fontSize: 18),
            ),

          ],
        ),
      ),
    );
  }
}