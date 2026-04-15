import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ButtonsScreens extends StatelessWidget {

    static const name = 'Buttons_Screens';

  const ButtonsScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('buttons screens')),
        body: _ButtonsView(),
        floatingActionButton: FloatingActionButton(
          onPressed: (){
            context.pop();
          },
          child: Icon(Icons.arrow_back_ios_new_rounded),),
      );
}
}

class _ButtonsView extends StatelessWidget {
  const _ButtonsView(
  );

  @override
  Widget build(BuildContext context) {
    
    final colors = Theme.of(context).colorScheme;
    
    return SizedBox(
      width: double.infinity,
      child:Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: WrapAlignment.center,
          spacing: 10,
          children: [
            ElevatedButton(
              onPressed: (){}, 
              child: Text('elevated')),
        
            FilledButton(
              onPressed: (){}, 
              child: Icon(Icons.add_home_work_outlined)),

            OutlinedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(colors.tertiary)
              ),
              onPressed: (){}, 
              child: Icon(Icons.search)),
              
            TextButton.icon(onPressed: (){},
            icon: Icon(Icons.alternate_email_outlined), 
            label: Text('textbuttons')),

            FilledButton.tonal(
              onPressed: (){}, 
              child: Text('button tonal')),

            CustomButtons()
          ],
        ),
      )
    );
  }
}


class CustomButtons extends StatelessWidget {
  const CustomButtons({super.key});

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(20),
      child: Material(
        color: colors.secondary,
        child: InkWell(
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
            child: Text('buttonpropio'),
          ),
        ),
      ),
    );
  }
}