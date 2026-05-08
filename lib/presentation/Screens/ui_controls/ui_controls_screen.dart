import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UiControlsScreen extends StatelessWidget {

  static const name = 'Ui Controls Screens';

  const UiControlsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('controles para app'),
      ),
      body: UiControlsView(),
    );
  }
}

class UiControlsView extends StatefulWidget {
  const UiControlsView({
    super.key,
  });

  @override
  State<UiControlsView> createState() => _UiControlsViewState();
}


enum Eat {chicken, fish, tocino, fruit}
class _UiControlsViewState extends State<UiControlsView> {


  bool isDeveloper = true;
  Eat selectedEat = Eat.chicken;
  bool desayuno = false;
  bool almuerzo = false;
  bool cena = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SwitchListTile(
          title: Text('developer mode'),
          subtitle: Text('controle adicionales'),
          value: isDeveloper, 
          onChanged: (value) => setState(() {
            isDeveloper = !isDeveloper;
          }),
          ),

          ExpansionTile(
            title: Text('menus disponibles'),
            subtitle: Text('$selectedEat'),
            children: [
              
            RadioGroup(
            groupValue: selectedEat,
            onChanged: (value) => setState(() {
              selectedEat = value!;
            }), 
            child: Column(
              children: [
                RadioListTile(
                  value: Eat.chicken,
                  title: Text('comer pollo'),
                  ),
                RadioListTile(value: Eat.fish,
                title: Text('comer pescado'),
                ),
                RadioListTile(value: Eat.tocino,
                title: Text('comer tocino'),
                ),
                RadioListTile(value: Eat.fruit,
                title: Text('comer fruta'),
                ),

              ],
            ))
            ],
            ),

          CheckboxListTile(
            title: Text('quieres desayuno'),
            value: desayuno, 
            onChanged: (value) =>  setState(() {
              desayuno = !desayuno;
            })),
          CheckboxListTile(
            title: Text('quieres almuerzo'),
            value: almuerzo, 
            onChanged: (value) =>  setState(() {
              almuerzo = !almuerzo;
            })),
          CheckboxListTile(
            title: Text('quieres cena'),
            value: cena, 
            onChanged: (value) =>  setState(() {
              cena = !cena;
            }))
      ],
    );
  }
}