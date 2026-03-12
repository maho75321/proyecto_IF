import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Quemaduras extends StatefulWidget {
  @override
  State<Quemaduras> createState() => _QuemadurasState();
}

class _QuemadurasState extends State<Quemaduras> {

  String texto = "";

  @override
  void initState() {
    super.initState();
    cargarTexto();
  }

  cargarTexto() async {
    String data = await rootBundle.loadString('assets/textos/quemaduras.txt');

    setState(() {
      texto = data;
    });
  }

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(
        title: Text("Quemaduras"),
      ),

      body: SingleChildScrollView(

        padding: EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Image.network(
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcToaNJU8_-KWKtBdglkZa0OUHdVUlW3guI8XA&s",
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