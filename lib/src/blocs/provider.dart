import 'package:flutter/cupertino.dart';

import 'bloc.dart';

class Provider extends InheritedWidget {
  final bloc = Bloc();

  Provider({required super.child});

  @override
  bool updateShouldNotify(_) => true;

  static Bloc of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<Provider>()!.bloc;
  }
}
