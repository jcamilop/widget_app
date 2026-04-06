

import 'package:flutter/material.dart';
import 'package:widget_app/config/menu/menu_item.dart';
import 'package:widget_app/presentation/Screens/buttons/buttons_screens.dart';

class HomeScreens extends StatelessWidget {
  const HomeScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('pantalla 1'),
      ),
      body: _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView(
  );

  @override
  Widget build(BuildContext context) {

appMenuItems;

    return ListView.builder(
      itemCount: appMenuItems.length,
      itemBuilder:(context, index) {
        final menuItem = appMenuItems[index];
        return _CustomListTittle(menuItem: menuItem);
      }
      );
  }
}

class _CustomListTittle extends StatelessWidget {
  const _CustomListTittle({
    
    required this.menuItem,
  });

  final MenuItem menuItem;

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;

    return ListTile(
      title:Text(menuItem.title),
      subtitle: Text(menuItem.subtittle),
      leading: Icon(menuItem.icon, color:colors.primary ,),
      trailing: Icon(Icons.arrow_forward_ios_rounded, color: colors.primary,),
      onTap: () {
        Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (context) => const ButtonsScreens(),
    ),
  );
      },
    );
  }
}