import 'package:flutter/material.dart';

import '../theme/my_theme.dart';

class MyThemeModel extends ChangeNotifier{
  bool isDark = false;
  ThemeData get currentTheme => isDark ? MyTheme.darkTheme : MyTheme.lightTheme;

  void switchTheme() {
    isDark = !isDark;
    notifyListeners();
  }
}