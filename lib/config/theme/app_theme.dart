import 'package:flutter/material.dart';

const colorList = <Color>[
  Colors.blue,
  Colors.teal,
  Colors.green,
  Colors.redAccent,
  Colors.deepPurple,
  Colors.purple,
  Colors.purpleAccent,
  Colors.orange,
  Colors.deepOrange,
  Colors.pink,
  Colors.pinkAccent,
  Colors.lightBlueAccent,
  Colors.greenAccent,
];

class AppTheme {
  final int selectedColor;
  final bool darkMode;

  AppTheme({required this.selectedColor, this.darkMode = false})
      : assert(selectedColor >= 0 && selectedColor < colorList.length,
            'Color must be between 0 and ${colorList.length - 1}');

  ThemeData getTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: darkMode ? Brightness.dark : Brightness.light,
      colorSchemeSeed: colorList[selectedColor],
      appBarTheme: AppBarTheme(centerTitle: false),
    );
  }
}
