import '../models/cep_service.dart';
import '../models/estoque_repository.dart';
import 'auth_controller.dart';
import 'produto_controller.dart';
import 'venda_controller.dart';

class AppControllers {
  late final EstoqueRepository repositorio = EstoqueRepository();
  late final AuthController auth = AuthController();
  late final ProdutoController produtos = ProdutoController(repositorio);
  late final VendaController vendas =
      VendaController(repositorio, CepService());
}
