import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/screens/mainPage.dart';

class AppRoutes {
  static const home = '/';

  static final Map<String, WidgetBuilder> routes = {
    home: (_) => const MainPage(),
  };
}
