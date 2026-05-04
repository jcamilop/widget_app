import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


class SnackbarScreen extends StatelessWidget {

  static const name = 'Snackbar Screen';
  
   SnackbarScreen({super.key});
   
  final snackBar = SnackBar(
    content: Text('hola mundo'),
    duration: Duration(seconds: 2),
    action: SnackBarAction(label: 'ok!', onPressed: (){}),
  );
  
  void opendialog(BuildContext context){
    showDialog(context: context, 
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      title: Text('dialogo personalizado'),
      content: Text('Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.'),
      actions: [
        TextButton(onPressed: ()=> context.pop(), child: Text('cancelar')),
        FilledButton(onPressed: ()=>context.pop(), child: Text('Aceptar'))
      ],
    ),);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Snackbars'),
      ),
      body: Center(
       child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FilledButton(
            onPressed: (){
              showAboutDialog(
              context: context,
              barrierDismissible: false,
              children: [Text('Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.')]
              );
            }, 
            child: Text('dialogo de flutter')),
        
          FilledButton(
            onPressed:()=>opendialog(context), 
            child: Text('dialogo perosnalizado'))
        ],
       ),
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