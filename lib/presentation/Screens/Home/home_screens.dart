

import 'package:flutter/material.dart';
import 'package:widget_app/config/menu/menu_item.dart';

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
        return ListTile(
          title: Text('$Title'),
        );
      }
      );
  }
}