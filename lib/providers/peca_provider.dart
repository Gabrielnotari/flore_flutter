// lib/providers/peca_provider.dart
import 'package:flutter/foundation.dart';
import '../core/models/models.dart';

enum PecaStatus { initial, loading, success, error }

class PecaProvider extends ChangeNotifier {
  PecaStatus _status   = PecaStatus.initial;
  String?    _errorMsg;
  List<Peca> _pecas    = [];
  Peca?      _rascunho; // peça sendo cadastrada (form state)

  PecaStatus  get status   => _status;
  String?     get errorMsg => _errorMsg;
  List<Peca>  get pecas    => List.unmodifiable(_pecas);

  // ── Dados do formulário de cadastro ──────────────────────────────────────
  String      _nome      = '';
  String      _descricao = '';
  String      _preco     = '';
  String      _tamanho   = '';
  Categoria?  _categoria;
  EstadoPeca? _estado;
  String?     _imagemPath;

  String      get nome       => _nome;
  String      get descricao  => _descricao;
  String      get preco      => _preco;
  String      get tamanho    => _tamanho;
  Categoria?  get categoria  => _categoria;
  EstadoPeca? get estado     => _estado;
  String?     get imagemPath => _imagemPath;

  void setNome(String v)        { _nome = v;       notifyListeners(); }
  void setDescricao(String v)   { _descricao = v;  notifyListeners(); }
  void setPreco(String v)       { _preco = v;      notifyListeners(); }
  void setTamanho(String v)     { _tamanho = v;    notifyListeners(); }
  void setCategoria(Categoria v){ _categoria = v;  notifyListeners(); }
  void setEstado(EstadoPeca v)  { _estado = v;     notifyListeners(); }
  void setImagemPath(String? v) { _imagemPath = v; notifyListeners(); }

  void resetForm() {
    _nome = ''; _descricao = ''; _preco = ''; _tamanho = '';
    _categoria = null; _estado = null; _imagemPath = null;
    _status = PecaStatus.initial; _errorMsg = null;
    notifyListeners();
  }

  bool get formValido =>
      _nome.isNotEmpty &&
          _preco.isNotEmpty &&
          _tamanho.isNotEmpty &&
          _categoria != null &&
          _estado != null;

  // ── Mock de dados (equivalente ao PecaRepository mocado em Kotlin) ───────
  void _loadMocks() {
    _pecas = [
      Peca(
        id: 'p1', nome: 'Vestido Floral Midi', descricao: 'Lindo vestido floral',
        preco: 89.0, tamanho: 'M', categoria: Categoria.vestidos,
        estado: EstadoPeca.otimo, vendedorId: 'usr_001',
        criadaEm: DateTime.now(), imagemPath: null,
      ),
      Peca(
        id: 'p2', nome: 'Jaqueta Jeans', descricao: 'Jaqueta vintage anos 90',
        preco: 150.0, tamanho: 'G', categoria: Categoria.jaquetas,
        estado: EstadoPeca.bom, vendedorId: 'usr_001',
        criadaEm: DateTime.now(), imagemPath: null,
      ),
    ];
  }

  Future<void> carregarPecas() async {
    _status = PecaStatus.loading;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 600));
    _loadMocks();
    _status = PecaStatus.success;
    notifyListeners();
  }

  // ── Cadastrar nova peça ───────────────────────────────────────────────────
  Future<bool> cadastrarPeca(String vendedorId) async {
    if (!formValido) {
      _errorMsg = 'Preencha todos os campos obrigatórios';
      notifyListeners();
      return false;
    }

    _status = PecaStatus.loading;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 800)); // simula chamada API

    final nova = Peca(
      id:          'p_${DateTime.now().millisecondsSinceEpoch}',
      nome:        _nome,
      descricao:   _descricao,
      preco:       double.tryParse(_preco.replaceAll(',', '.')) ?? 0,
      tamanho:     _tamanho,
      categoria:   _categoria!,
      estado:      _estado!,
      imagemPath:  _imagemPath,
      vendedorId:  vendedorId,
      criadaEm:    DateTime.now(),
    );

    _pecas.insert(0, nova);
    _status = PecaStatus.success;
    resetForm();
    return true;
  }
}