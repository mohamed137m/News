import 'package:flutter/cupertino.dart';

mixin Safenotifay on ChangeNotifier {
  bool isDispose = false;

  notify()
  {
    if(!isDispose) notifyListeners();
  }
  @override
  void dispose() {
    isDispose = true;
    super.dispose();
  }
}