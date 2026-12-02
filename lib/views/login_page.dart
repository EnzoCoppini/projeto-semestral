import 'package:flutter/material.dart';

import '../controllers/app_controllers.dart';
import '../controllers/auth_controller.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  final AppControllers controllers;
  const LoginPage({super.key, required this.controllers});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late final TextEditingController _usuarioCtrl;
  late final TextEditingController _senhaCtrl;
  bool _ocultarSenha = true;
  String? _erro;

  AuthController get _auth => widget.controllers.auth;

  @override
  void initState() {
    super.initState();
    _usuarioCtrl = TextEditingController(text: _auth.usuarioPadrao);
    _senhaCtrl = TextEditingController(text: _auth.senhaPadrao);
  }

  @override
  void dispose() {
    _usuarioCtrl.dispose();
    _senhaCtrl.dispose();
    super.dispose();
  }

  void _entrar() {
    if (_auth.login(_usuarioCtrl.text, _senhaCtrl.text)) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(
          builder: (_) => HomePage(controllers: widget.controllers)));
    } else {
      setState(() => _erro = 'Usuário ou senha incorretos');
    }
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.inventory_2,
                        size: 56, color: tema.colorScheme.primary),
                    const SizedBox(height: 12),
                    Text('Controle de Estoque',
                        style: tema.textTheme.headlineSmall),
                    const SizedBox(height: 24),
                    TextField(
                      controller: _usuarioCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Usuário',
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _senhaCtrl,
                      obscureText: _ocultarSenha,
                      onSubmitted: (_) => _entrar(),
                      decoration: InputDecoration(
                        labelText: 'Senha',
                        prefixIcon: const Icon(Icons.lock),
                        border: const OutlineInputBorder(),
                        suffixIcon: IconButton(
                          icon: Icon(_ocultarSenha
                              ? Icons.visibility
                              : Icons.visibility_off),
                          onPressed: () =>
                              setState(() => _ocultarSenha = !_ocultarSenha),
                        ),
                      ),
                    ),
                    if (_erro != null) ...[
                      const SizedBox(height: 12),
                      Text(_erro!,
                          style: TextStyle(color: tema.colorScheme.error)),
                    ],
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: FilledButton(
                        onPressed: _entrar,
                        child: const Text('Entrar'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
