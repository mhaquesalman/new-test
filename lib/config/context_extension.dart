import 'package:flutter/material.dart';

extension ContextExtension on BuildContext {
  double get deviceScreenWidth => MediaQuery.of(this).size.width;
  double get deviceScreenHeight => MediaQuery.of(this).size.height;
  Orientation get deviceScreenOrientation => MediaQuery.of(this).orientation;
  bool get isKeyboardClosed => MediaQuery.of(this).viewInsets.bottom == 0;

  bool get isFirstRoute => ModalRoute.of(this)?.isFirst ?? false;
  bool get isCurrentRoute => ModalRoute.of(this)?.isCurrent ?? false;

  void screenPop() => Navigator.of(this).pop();

  void screenPopWithResult(String data) => Navigator.of(this).pop(data);

  void screenPush(String routeName, {Object? arguments}) =>
      Navigator.of(this).pushNamed(routeName, arguments: arguments);

  void screenPushWithResult(String routeName, void Function(dynamic) callback, {Object? arguments}) =>
      Navigator.of(this).pushNamed(routeName, arguments: arguments).then((result) {
        callback(result);
      });

  void screenPushReplace(String routeName, {Object? arguments}) =>
      Navigator.of(this).pushReplacementNamed(routeName, arguments: arguments);

  void screenPushAndRemoveUntilRemoveFirstScreen(String routeName, {Object? arguments}) => Navigator.of(this)
      .pushNamedAndRemoveUntil(routeName, (route) => false, arguments: arguments);

  void screenPushAndRemoveUntilKeepFirstScreen(String routeName, {Object? arguments}) =>
      Navigator.of(this).pushNamedAndRemoveUntil(routeName, (route) => route.isFirst, arguments: arguments);

}