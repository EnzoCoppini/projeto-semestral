class AuthController {
  static const _usuario = 'admin';
  static const _senha = 'admin';

  String get usuarioPadrao => _usuario;
  String get senhaPadrao => _senha;

  bool login(String usuario, String senha) =>
      usuario == _usuario && senha == _senha;
}
