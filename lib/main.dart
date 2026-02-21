import 'package:expose2026/core/routeur.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApplication());
}
class MyApplication extends StatelessWidget {
  const MyApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //nos routes
      routes: Routeur.toutLesRoutes,
      initialRoute: Routeur.route,
      onUnknownRoute: Routeur.routeParDefaut,
    );
  }
}