import 'package:flutter/material.dart';


class SnackbarScreen extends StatelessWidget {

  static const name = 'Snackbar Screen';
  
   SnackbarScreen({super.key});
   
  final snackBar = SnackBar(
    content: Text('hola mundo'),
    duration: Duration(seconds: 2),
    action: SnackBarAction(label: 'ok!', onPressed: (){}),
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
        onPressed: () {

        final scaffoldMessenger = ScaffoldMessenger.of(context);
  scaffoldMessenger.clearSnackBars(); // 👈 limpia los anteriores
  scaffoldMessenger.showSnackBar(snackBar);

},
  
        
          
      ),
          
    );
  }
}