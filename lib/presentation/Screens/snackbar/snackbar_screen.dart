import 'package:flutter/material.dart';

class SnackbarScreen extends StatelessWidget {

  static const name = 'Snackbar Screen';
  
   SnackbarScreen({super.key});

  final snackBar = SnackBar(
    content: Text('esto es un snackbars nos puede ayudar a mostrar informacion y dialogos de manera controlada'),
    action: SnackBarAction(label: 'ok!', onPressed:(){}),
    duration: Duration(seconds: 5),
  );
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Snackbars'),
      ),

      floatingActionButton: FloatingActionButton.extended(
        label: Text('mostrar dialogo'),
        icon: Icon(Icons.visibility_rounded),
        onPressed:(){
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        }
          
      ),
          
    );
  }
}