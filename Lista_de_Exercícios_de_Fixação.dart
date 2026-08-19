// BLOCO A — VARIÁVEIS, TIPOS E SAÍDA

// A1
void A1() {
  String produtor = 'João Silva';
  String cidade = 'Ceres';
  double area = 120.5;
  int anoSafra = 2026;

  print(
      'Produtor: $produtor | Cidade: $cidade | Área: $area ha | Safra: $anoSafra');
}

// A2
void A2() {
  var produtor = 'João Silva'; // String
  var cidade = 'Ceres'; // String
  var area = 120.5; // double
  var anoSafra = 2026; // int

  print(
      'Produtor: $produtor | Cidade: $cidade | Área: $area ha | Safra: $anoSafra');
}

// A3
void A3() {
  const double alqueireGoiano = 4.84;
  final DateTime agora = DateTime.now();

  print('Alqueire goiano: $alqueireGoiano ha');
  print('Data atual: $agora');

  // const não pode receber DateTime.now(), pois o valor
  // precisa ser conhecido em tempo de compilação.
  // final pode receber um valor definido em tempo de execução,
  // mas depois que recebe o valor não pode ser alterado.
}

// A4
void A4() {
  double hectares = 20;
  const double alqueireGoiano = 4.84;

  double alqueires = hectares / alqueireGoiano;

  print('${alqueires.toStringAsFixed(2)} alqueires goianos');
}

// A5
void A5() {
  double saca1 = 128.40;
  double saca2 = 135.50;
  double saca3 = 121.90;

  double maior = saca1;

  if (saca2 > maior) {
    maior = saca2;
  }

  if (saca3 > maior) {
    maior = saca3;
  }

  double menor = saca1;

  if (saca2 < menor) {
    menor = saca2;
  }

  if (saca3 < menor) {
    menor = saca3;
  }

  double media = (saca1 + saca2 + saca3) / 3;

  print('Maior: R\$ ${maior.toStringAsFixed(2)}');
  print('Menor: R\$ ${menor.toStringAsFixed(2)}');
  print('Média: R\$ ${media.toStringAsFixed(2)}');
}

// BLOCO B — SEGURANÇA CONTRA NULO

// B1
void B1() {
  String? telefone;

  print(telefone ?? 'não informado');
}

// B2
void B2() {
  String? telefone;

  // Esta linha causaria erro:
  // print(telefone.length);

  // Correção usando ?..
  print(telefone?.length);
}

// B3
String classificarChuva(double? chuvaMm) {
  if (chuvaMm == null) {
    return 'sem registro';
  }

  if (chuvaMm < 20) {
    return 'seca';
  }

  return 'normal';
}

void B3() {
  print(classificarChuva(null));
  print(classificarChuva(10));
  print(classificarChuva(50));
}

// B4
double? calcularSacasPorHectare(
    double? sacas, double? area) {
  if (sacas == null || area == null || area <= 0) {
    return null;
  }

  return sacas / area;
}

void B4() {
  double? resultado = calcularSacasPorHectare(5000, 100);

  if (resultado != null) {
    print(
        'Produtividade: ${resultado.toStringAsFixed(2)} sc/ha');
  } else {
    print('Não foi possível calcular.');
  }
}

// B5
void B5() {
  String? telefone;

  // Esta linha causa uma quebra em tempo de execução:
  // print(telefone!);

  // O operador ! deve ser evitado quando não temos certeza
  // de que o valor não é nulo.
}

// BLOCO C — TEXTO

// C1
void C1() {
  int talhao = 3;
  double area = 42.0;
  String cultura = 'milho';

  print(
      'O Talhão $talhao tem ${area.toStringAsFixed(1)} ha plantados com $cultura');
}

// C2
void C2() {
  double valor = 128.40;

  String valorFormatado =
      valor.toStringAsFixed(2).replaceAll('.', ',');

  print('R\$ $valorFormatado');
}

// C3
void C3() {
  String endereco = '''
Cooperativa Agropecuária de Ceres
Rua Principal, 150
Centro
Ceres - GO
CEP: 76300-000
''';

  print(endereco);
}

// C4
void C4() {
  String texto = '  soja , milho , sorgo  ';

  List<String> culturas = texto
      .split(',')
      .map((cultura) => cultura.trim().toUpperCase())
      .toList();

  print(culturas);
}

// BLOCO D — DECISÃO E REPETIÇÃO

// D1
void D1() {
  double produtividade = 65;

  if (produtividade < 50) {
    print('Baixa produtividade');
  } else if (produtividade <= 70) {
    print('Produtividade média');
  } else {
    print('Alta produtividade');
  }
}

// D2
void D2() {
  double produtividade = 75;

  String resultado = switch (produtividade) {
    < 50 => 'Baixa produtividade',
    <= 70 => 'Produtividade média',
    _ => 'Alta produtividade'
  };

  print(resultado);
}

// D3
void D3() {
  const double alqueire = 4.84;

  for (int hectares = 10; hectares <= 100; hectares += 10) {
    double resultado = hectares / alqueire;

    print(
        '$hectares ha = ${resultado.toStringAsFixed(2)} alqueires');
  }
}

// D4
void D4() {
  int estoque = 5000;
  int retirada = 350;
  int dias = 0;

  while (estoque > 0) {
    estoque -= retirada;
    dias++;
  }

  print('Serão necessários $dias dias.');
}

// D5
void D5() {
  List<String> meses = [
    'Setembro',
    'Outubro',
    'Novembro',
    'Dezembro'
  ];

  int numero = 1;

  for (String mes in meses) {
    print('$numero - $mes');
    numero++;
  }
}

// D6
void D6() {
  List<double> areas = [20, -5, 30, 50, 0, 80, 40];

  double soma = 0;

  for (double area in areas) {
    if (area <= 0) {
      continue;
    }

    soma += area;

    if (soma > 200) {
      break;
    }
  }

  print('Soma: $soma ha');
}

// BLOCO E — COLEÇÕES

// E1
void E1() {
  List<String> culturas = [
    'soja',
    'milho',
    'sorgo'
  ];

  culturas.add('algodão');
  culturas.remove('sorgo');

  print('Lista: $culturas');
  print('Tamanho: ${culturas.length}');
  print('Primeiro: ${culturas.first}');
  print('Último: ${culturas.last}');
}

// E2
void E2() {
  List<String> culturas = [
    'soja',
    'milho',
    'soja',
    'sorgo',
    'milho'
  ];

  Set<String> conjunto = culturas.toSet();

  print('Lista original: $culturas');
  print('Conjunto: $conjunto');
}

// E3
void E3() {
  Map<String, double> cotacoes = {
    'soja': 128.40,
    'milho': 72.50,
    'sorgo': 65.30
  };

  cotacoes['algodão'] = 150.00;

  print('Soja: ${cotacoes['soja']}');
  print('Arroz: ${cotacoes['arroz']}');
}

// E4
void E4() {
  Map<String, double> cotacoes = {
    'soja': 128.40,
    'milho': 72.50,
    'sorgo': 65.30
  };

  for (var entrada in cotacoes.entries) {
    print(
        '${entrada.key}: R\$ ${entrada.value.toStringAsFixed(2).replaceAll('.', ',')}');
  }
}

// E5
void E5() {
  List<double> areas = [
    15,
    35,
    42,
    50,
    25,
    60
  ];

  const double alqueire = 4.84;

  double total = areas
      .where((area) => area > 30)
      .map((area) => area / alqueire)
      .fold(0, (soma, area) => soma + area);

  print(
      'Total em alqueires: ${total.toStringAsFixed(2)}');
}

// E6
void E6() {
  List<double> areas = [
    15,
    35,
    42,
    50,
    25,
    60
  ];

  bool existeAcima40 =
      areas.any((area) => area > 40);

  bool todosAcima10 =
      areas.every((area) => area > 10);

  double primeiroAbaixo20 =
      areas.firstWhere((area) => area < 20);

  print('Existe acima de 40? $existeAcima40');
  print('Todos acima de 10? $todosAcima10');
  print('Primeiro abaixo de 20: $primeiroAbaixo20');
}

// E7
void E7() {
  List<double> areas = [
    20,
    50,
    15,
    80,
    40
  ];

  areas.sort((a, b) => b.compareTo(a));

  print('Maior para menor: $areas');

  areas.sort((a, b) => a.compareTo(b));

  print('Menor para maior: $areas');
}

// BLOCO F — FUNÇÕES

// F1
double hectaresParaAlqueires(double hectares) {
  return hectares / 4.84;
}

double hectaresParaAlqueiresSeta(double hectares) =>
    hectares / 4.84;

void F1() {
  print(hectaresParaAlqueires(20));
  print(hectaresParaAlqueiresSeta(20));
}

// F2
String formatarNumero(double numero, [int casas = 1]) {
  return numero.toStringAsFixed(casas);
}

void F2() {
  print(formatarNumero(123.456));
  print(formatarNumero(123.456, 3));
}

// F3
void cadastrarProdutor({
  required String nome,
  required double area,
  String cultura = 'soja',
}) {
  print(
      'Nome: $nome | Área: $area ha | Cultura: $cultura');
}

void F3() {
  cadastrarProdutor(
    area: 100,
    nome: 'João',
    cultura: 'milho',
  );

  cadastrarProdutor(
    area: 50,
    nome: 'Carlos',
  );
}

// F4
void transformarAreas(
    List<double> areas,
    double Function(double) transformacao) {

  for (double area in areas) {
    print(transformacao(area));
  }
}

void F4() {
  List<double> areas = [10, 20, 30];

  transformarAreas(
    areas,
    (area) => area * 2,
  );

  transformarAreas(
    areas,
    (area) => area / 4.84,
  );
}

// F5
double calcularReceita({
  required double area,
  required double produtividade,
  required double precoSaca,
}) {
  return area * produtividade * precoSaca;
}

void F5() {
  double receita = calcularReceita(
    area: 100,
    produtividade: 60,
    precoSaca: 128.40,
  );

  print('Receita: R\$ ${receita.toStringAsFixed(2)}');
}

// BLOCO G — CLASSES E OBJETOS

// G1 e G2
class Produtor {
  final String nome;
  final String cidade;
  final String? telefone;

  Produtor({
    required this.nome,
    required this.cidade,
    required this.telefone,
  });

  Produtor.semTelefone({
    required this.nome,
    required this.cidade,
  }) : telefone = null;

  @override
  String toString() {
    return 'Produtor: $nome | Cidade: $cidade | Telefone: ${telefone ?? "não informado"}';
  }
}

// G3, G4 e G5
class Talhao {
  static const double alqueireGoiano = 4.84;

  final String nome;
  final double area;
  final String cultura;

  Talhao({
    required this.nome,
    required this.area,
    required this.cultura,
  });

  double get areaEmAlqueires =>
      area / alqueireGoiano;

  bool get pequeno =>
      area < 20;

  @override
  String toString() {
    return '$nome - $area ha - $cultura';
  }
}

// G1
void G1() {
  Produtor produtor = Produtor(
    nome: 'João',
    cidade: 'Ceres',
    telefone: '62999999999',
  );

  print(produtor);
}

// G2
void G2() {
  Produtor produtor = Produtor.semTelefone(
    nome: 'Carlos',
    cidade: 'Itapaci',
  );

  print(produtor);
}

// G3
void G3() {
  Talhao talhao = Talhao(
    nome: 'Talhão 1',
    area: 15,
    cultura: 'Soja',
  );

  print(
      'Área em alqueires: ${talhao.areaEmAlqueires.toStringAsFixed(2)}');

  print('É pequeno? ${talhao.pequeno}');
}

// G4
void G4() {
  Talhao talhao = Talhao(
    nome: 'Talhão 2',
    area: 40,
    cultura: 'Milho',
  );

  print(talhao);
}

// G5
void G5() {
  print('Alqueire: ${Talhao.alqueireGoiano} ha');
}

// G6
void G6() {
  List<Talhao> talhoes = [
    Talhao(
      nome: 'Talhão 1',
      area: 20,
      cultura: 'soja',
    ),
    Talhao(
      nome: 'Talhão 2',
      area: 50,
      cultura: 'milho',
    ),
    Talhao(
      nome: 'Talhão 3',
      area: 35,
      cultura: 'soja',
    ),
  ];

  double areaTotal = talhoes.fold(
    0,
    (soma, talhao) => soma + talhao.area,
  );

  List<Talhao> apenasSoja =
      talhoes.where((t) => t.cultura == 'soja').toList();

  Talhao maior = talhoes.reduce(
    (a, b) => a.area > b.area ? a : b,
  );

  print('Área total: $areaTotal ha');
  print('Talhões de soja: $apenasSoja');
  print('Maior talhão: $maior');
}

// G7
abstract class Cultura {
  final String nome;
  final int cicloDias;

  Cultura({
    required this.nome,
    required this.cicloDias,
  });

  String resumo();
}

class Soja extends Cultura {
  Soja()
      : super(
          nome: 'Soja',
          cicloDias: 120,
        );

  @override
  String resumo() {
    return '$nome - ciclo de $cicloDias dias';
  }
}

class Milho extends Cultura {
  Milho()
      : super(
          nome: 'Milho',
          cicloDias: 130,
        );

  @override
  String resumo() {
    return '$nome - ciclo de $cicloDias dias';
  }
}

void G7() {
  List<Cultura> culturas = [
    Soja(),
    Milho(),
  ];

  for (Cultura cultura in culturas) {
    print(cultura.resumo());
  }
}

// BLOCO H — ENUMS E EXCEÇÕES

// H1
enum Atividade {
  plantio,
  adubacao,
  pulverizacao,
  colheita,
}

String descricaoAtividade(Atividade atividade) {
  return switch (atividade) {
    Atividade.plantio => 'Preparação e plantio da cultura',
    Atividade.adubacao => 'Aplicação de adubo',
    Atividade.pulverizacao => 'Aplicação de defensivo',
    Atividade.colheita => 'Colheita da produção',
  };
}

void H1() {
  print(descricaoAtividade(Atividade.plantio));
  print(descricaoAtividade(Atividade.colheita));
}

// H2
enum AtividadeInfo {
  plantio(
    'Plantio',
    false,
  ),
  adubacao(
    'Adubação',
    false,
  ),
  pulverizacao(
    'Pulverização',
    true,
  ),
  colheita(
    'Colheita',
    false,
  );

  final String rotulo;
  final bool exigeDefensivo;

  const AtividadeInfo(
    this.rotulo,
    this.exigeDefensivo,
  );
}

void H2() {
  for (var atividade in AtividadeInfo.values) {
    print(
      '${atividade.rotulo} | '
      'Exige defensivo: ${atividade.exigeDefensivo}',
    );
  }
}

// H3 e H4
void validarArea(double area) {
  if (area <= 0) {
    throw ArgumentError(
      'A área deve ser maior que zero.',
    );
  }

  print('Área válida: $area ha');
}

void H3_H4() {
  try {
    validarArea(0);
  } on ArgumentError catch (erro) {
    print('Erro: $erro');
  } finally {
    print('Bloco finally executado.');
  }

  print('---');

  try {
    validarArea(50);
  } on ArgumentError catch (erro) {
    print('Erro: $erro');
  } finally {
    print('Bloco finally executado.');
  }
}

// BLOCO I — CÓDIGO ASSÍNCRONO

// I1
Future<double> lerUmidade() async {
  await Future.delayed(
    const Duration(seconds: 2),
  );

  return 65.5;
}

Future<void> I1() async {
  print('Iniciando leitura...');

  double umidade = await lerUmidade();

  print('Umidade: $umidade%');
  print('Leitura finalizada.');
}

// I2
Future<void> I2() async {
  Future<double> resultado = lerUmidade();

  print(resultado);

  // Sem await, recebemos um Future<double>,
  // e não o valor double diretamente.
}

// I3
Future<void> I3() async {
  Stopwatch cronometro = Stopwatch()..start();

  double umidade1 = await lerUmidade();
  double umidade2 = await lerUmidade();
  double umidade3 = await lerUmidade();

  cronometro.stop();

  print('Leituras sequenciais:');
  print(umidade1);
  print(umidade2);
  print(umidade3);

  print(
      'Tempo sequencial: ${cronometro.elapsedMilliseconds} ms');

  cronometro.reset();
  cronometro.start();

  List<double> resultados = await Future.wait([
    lerUmidade(),
    lerUmidade(),
    lerUmidade(),
  ]);

  cronometro.stop();

  print('Leituras simultâneas:');
  print(resultados);

  print(
      'Tempo simultâneo: ${cronometro.elapsedMilliseconds} ms');

  // As leituras sequenciais levam aproximadamente 6 segundos.
  // As leituras simultâneas levam aproximadamente 2 segundos.
}

// BLOCO J — INTEGRADORES

// J1
void J1() {
  List<Talhao> talhoes = [
    Talhao(
      nome: 'Talhão 1',
      area: 40,
      cultura: 'soja',
    ),
    Talhao(
      nome: 'Talhão 2',
      area: 30,
      cultura: 'milho',
    ),
    Talhao(
      nome: 'Talhão 3',
      area: 50,
      cultura: 'soja',
    ),
    Talhao(
      nome: 'Talhão 4',
      area: 20,
      cultura: 'sorgo',
    ),
  ];

  double areaTotal = talhoes.fold(
    0,
    (soma, talhao) => soma + talhao.area,
  );

  Map<String, double> areaPorCultura = {};

  for (Talhao talhao in talhoes) {
    areaPorCultura[talhao.cultura] =
        (areaPorCultura[talhao.cultura] ?? 0) +
        talhao.area;
  }

  Talhao maiorTalhao = talhoes.reduce(
    (a, b) => a.area > b.area ? a : b,
  );

  print('RELATÓRIO DA PROPRIEDADE');

  print(
      'Área total: ${areaTotal.toStringAsFixed(2).replaceAll('.', ',')} ha');

  print('Área por cultura:');

  areaPorCultura.forEach((cultura, area) {
    double percentual =
        (area / areaTotal) * 100;

    print(
        '$cultura: '
        '${area.toStringAsFixed(2).replaceAll('.', ',')} ha '
        '(${percentual.toStringAsFixed(2).replaceAll('.', ',')}%)');
  });

  print('Maior talhão:');
  print(
      '${maiorTalhao.nome} - '
      '${maiorTalhao.area.toStringAsFixed(2).replaceAll('.', ',')} ha');
}

// J2
class Registro {
  final Talhao talhao;
  final AtividadeInfo atividade;
  final DateTime data;
  final String? observacao;

  Registro({
    required this.talhao,
    required this.atividade,
    required this.data,
    this.observacao,
  });
}

void validarData(DateTime data) {
  DateTime agora = DateTime.now();

  if (data.isAfter(agora)) {
    throw ArgumentError(
      'A data não pode estar no futuro.',
    );
  }
}

void J2() {
  List<Talhao> talhoes = [
    Talhao(
      nome: 'Talhão 1',
      area: 40,
      cultura: 'soja',
    ),
    Talhao(
      nome: 'Talhão 2',
      area: 30,
      cultura: 'milho',
    ),
  ];

  List<Registro> registros = [
    Registro(
      talhao: talhoes[0],
      atividade: AtividadeInfo.plantio,
      data: DateTime(2026, 1, 10),
      observacao: 'Plantio realizado.',
    ),
    Registro(
      talhao: talhoes[0],
      atividade: AtividadeInfo.adubacao,
      data: DateTime(2026, 2, 5),
      observacao: 'Primeira adubação.',
    ),
    Registro(
      talhao: talhoes[1],
      atividade: AtividadeInfo.plantio,
      data: DateTime(2026, 1, 15),
    ),
    Registro(
      talhao: talhoes[1],
      atividade: AtividadeInfo.pulverizacao,
      data: DateTime(2026, 2, 20),
      observacao: 'Controle de pragas.',
    ),
  ];

  Map<String, List<Registro>> agrupados = {};

  for (Registro registro in registros) {
    agrupados.putIfAbsent(
      registro.talhao.nome,
      () => [],
    );

    agrupados[registro.talhao.nome]!.add(registro);
  }

  agrupados.forEach((talhao, registrosTalhao) {
    print('\n$talhao');

    for (Registro registro in registrosTalhao) {
      try {
        validarData(registro.data);

        String data =
            '${registro.data.day.toString().padLeft(2, '0')}/'
            '${registro.data.month.toString().padLeft(2, '0')}/'
            '${registro.data.year}';

        print(
            '$data - ${registro.atividade.rotulo}'
            '${registro.observacao != null ? " - ${registro.observacao}" : ""}');
      } on ArgumentError catch (erro) {
        print('Erro no registro: $erro');
      }
    }
  });
}

// J3
Future<Map<String, double>> consultarCotacoes() async {
  await Future.delayed(
    const Duration(seconds: 2),
  );

  return {
    'soja': 128.40,
    'milho': 72.50,
    'sorgo': 65.30,
  };
}

Future<void> J3() async {
  List<Talhao> talhoes = [
    Talhao(
      nome: 'Talhão 1',
      area: 40,
      cultura: 'soja',
    ),
    Talhao(
      nome: 'Talhão 2',
      area: 30,
      cultura: 'milho',
    ),
    Talhao(
      nome: 'Talhão 3',
      area: 20,
      cultura: 'sorgo',
    ),
  ];

  print('Consultando cotações...');

  Map<String, double> cotacoes =
      await consultarCotacoes();

  double receitaTotal = 0;

  for (Talhao talhao in talhoes) {
    double produtividade = 60;
    double preco = cotacoes[talhao.cultura] ?? 0;

    double receita =
        talhao.area * produtividade * preco;

    receitaTotal += receita;

    print(
        '${talhao.nome}: R\$ '
        '${receita.toStringAsFixed(2).replaceAll('.', ',')}');
  }

  print(
      'Receita total: R\$ '
      '${receitaTotal.toStringAsFixed(2).replaceAll('.', ',')}');
}

// MAIN

Future<void> main() async {
  print('BLOCO A');
  A1();
  A2();
  A3();
  A4();
  A5();

  print('BLOCO B');
  B1();
  B2();
  B3();
  B4();
  B5();

  print('BLOCO C');
  C1();
  C2();
  C3();
  C4();

  print('BLOCO D');
  D1();
  D2();
  D3();
  D4();
  D5();
  D6();

  print('BLOCO E');
  E1();
  E2();
  E3();
  E4();
  E5();
  E6();
  E7();

  print('BLOCO F');
  F1();
  F2();
  F3();
  F4();
  F5();

  print('BLOCO G');
  G1();
  G2();
  G3();
  G4();
  G5();
  G6();
  G7();

  print('BLOCO H');
  H1();
  H2();
  H3_H4();

  print('BLOCO I');
  await I1();
  await I2();
  await I3();

  print('BLOCO J');
  J1();
  J2();
  await J3();
}