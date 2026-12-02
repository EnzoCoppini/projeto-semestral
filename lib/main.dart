import 'package:flutter/material.dart';

import 'controllers/app_controllers.dart';
import 'views/login_page.dart';

void main() => runApp(EstoqueApp(controllers: AppControllers()));

class EstoqueApp extends StatelessWidget {
  final AppControllers controllers;
  const EstoqueApp({super.key, required this.controllers});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Controle de Estoque',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: LoginPage(controllers: controllers),
    );
  }
}
