// lib/core/models/peca.dart
enum EstadoPeca {
  novo('Novo'),
  otimo('Ótimo'),
  bom('Bom'),
  regular('Regular');

  final String label;
  const EstadoPeca(this.label);
}

enum Categoria {
  vestidos('Vestidos', '👗'),
  calcas('Calças', '👖'),
  camisetas('Camisetas', '👕'),
  saias('Saias', '🩱'),
  jaquetas('Jaquetas', '🧥'),
  sapatos('Sapatos', '👠'),
  bolsas('Bolsas', '👜'),
  acessorios('Acessórios', '💍');

  final String label;
  final String emoji;
  const Categoria(this.label, this.emoji);
}

class Peca {
  final String id;
  final String nome;
  final String descricao;
  final double preco;
  final String tamanho;
  final Categoria categoria;
  final EstadoPeca estado;
  final String? imagemPath;  // caminho local ou URL
  final String vendedorId;
  final DateTime criadaEm;
  final bool disponivel;

  const Peca({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.preco,
    required this.tamanho,
    required this.categoria,
    required this.estado,
    this.imagemPath,
    required this.vendedorId,
    required this.criadaEm,
    this.disponivel = true,
  });

  Peca copyWith({
    String? nome,
    String? descricao,
    double? preco,
    String? tamanho,
    Categoria? categoria,
    EstadoPeca? estado,
    String? imagemPath,
    bool? disponivel,
  }) {
    return Peca(
      id: id,
      nome: nome ?? this.nome,
      descricao: descricao ?? this.descricao,
      preco: preco ?? this.preco,
      tamanho: tamanho ?? this.tamanho,
      categoria: categoria ?? this.categoria,
      estado: estado ?? this.estado,
      imagemPath: imagemPath ?? this.imagemPath,
      vendedorId: vendedorId,
      criadaEm: criadaEm,
      disponivel: disponivel ?? this.disponivel,
    );
  }
}

// lib/core/models/user.dart (mesmo arquivo por brevidade)
class FloreUser {
  final String id;
  final String nome;
  final String email;
  final String? fotoPath;

  const FloreUser({
    required this.id,
    required this.nome,
    required this.email,
    this.fotoPath,
  });
}