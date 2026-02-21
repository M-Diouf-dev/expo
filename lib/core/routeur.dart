import 'package:expose2026/views/lister.dart';
import 'package:flutter/material.dart';

abstract class Routeur {
  static const String route = "/lister";
  //le map dees routes
  static final Map<String,WidgetBuilder> toutLesRoutes = {
    route:(context)=>Lister(),
  };
  //routes par defaut
  static Route <dynamic> routeParDefaut(RouteSettings settings){
        return MaterialPageRoute(builder: (context) => Lister());
      }
}