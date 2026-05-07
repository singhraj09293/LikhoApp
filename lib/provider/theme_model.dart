import 'package:flutter/cupertino.dart';

class ThemeModel extends ChangeNotifier {
  bool isDark = false;

  void toggleDark() {
    isDark = !isDark;
    notifyListeners();
  }
}
