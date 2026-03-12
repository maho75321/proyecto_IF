import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Cortes extends StatefulWidget {
  @override
  State<Cortes> createState() => _CortesState();
}

class _CortesState extends State<Cortes> {

  String texto = "";

  @override
  void initState(){
    super.initState();
    cargarTexto();
  }

  cargarTexto() async{
    String data = await rootBundle.loadString('assets/textos/cortes.txt');

    setState(() {
      texto = data;
    });
  }

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(
        title: Text("Cortes"),
      ),

      body: SingleChildScrollView(

        padding: EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Image.network(
              "https://media.istockphoto.com/id/1282489811/es/vector/primeros-auxilios-para-la-herida-en-la-piel-procedimiento-de-tratamiento-para-el-corte-por.jpg?s=1024x1024&w=is&k=20&c=IpgAPKEDErlUXauw4D6i_5rgb2oYJwrYANBBGo4qw8U=",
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