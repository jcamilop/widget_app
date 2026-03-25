
import 'package:flutter/material.dart';

List<Color> colorsList = [
  Colors.blue,
  Colors.yellow,
  Colors.red,
  Colors.green,
  Colors.grey,
  Colors.orange,
  Colors.pinkAccent

];


class AppTheme {

final int selectedColors;

  AppTheme({
    this.selectedColors = 0
    })
    :assert(selectedColors >= 0, 'The selected number must be greater than 0'),
    assert(selectedColors < colorsList.length, 'The selected number must be less than ${colorsList.length -1}');

  ThemeData getTheme() => ThemeData(
    colorSchemeSeed: colorsList[selectedColors],
    appBarTheme: AppBarTheme(
      centerTitle: true,
    )
  );

}