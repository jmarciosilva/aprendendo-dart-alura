// Importa a biblioteca dart:io
// Essa biblioteca permite ler dados do teclado (entrada do usuário)
// e também imprimir no console
import 'dart:io';


// ======================================
// FUNÇÕES MATEMÁTICAS
// ======================================

// Cada função abaixo representa uma operação.
// Isso deixa o código organizado e reutilizável.

// Função responsável por SOMAR dois números
double soma(double a, double b) {
  // Recebe dois valores (a e b)
  // Retorna a soma entre eles
  return a + b;
}

// Função responsável por SUBTRAIR dois números
double subtracao(double a, double b) {
  // Retorna a diferença entre a e b
  return a - b;
}

// Função responsável por MULTIPLICAR dois números
double multiplicacao(double a, double b) {
  // Retorna o produto entre a e b
  return a * b;
}

// Função responsável por DIVIDIR dois números
double divisao(double a, double b) {
  // Antes de dividir, precisamos validar se o divisor é zero
  // pois divisão por zero gera erro matemático
  if (b == 0) {
    // "throw" lança uma exceção (erro controlado)
    // Esse erro será tratado no try/catch da função main
    throw Exception('Divisão por zero não é permitida');
  }

  // Se estiver tudo certo, retorna o resultado da divisão
  return a / b;
}


// ======================================
// FUNÇÃO PRINCIPAL (PONTO DE ENTRADA)
// ======================================

void main() {

  // -------------------------------
  // ENTRADA DE DADOS
  // -------------------------------

  // Solicita ao usuário o primeiro número
  print('Digite o primeiro número:');

  // Lê o que o usuário digitou no teclado
  // readLineSync() retorna uma String (texto) ou null
  var entrada1 = stdin.readLineSync();

  // Solicita o segundo número
  print('Digite o segundo número:');
  var entrada2 = stdin.readLineSync();

  // Solicita qual operação será realizada
  print('Escolha a operação (+, -, *, /):');
  var operacao = stdin.readLineSync();


  // -------------------------------
  // CONVERSÃO DE DADOS
  // -------------------------------

  // Como tudo que vem do teclado é texto (String),
  // precisamos converter para número (double)

  // tryParse tenta converter e:
  // - retorna o número se der certo
  // - retorna null se der erro
  var num1 = double.tryParse(entrada1 ?? '');
  var num2 = double.tryParse(entrada2 ?? '');


  // -------------------------------
  // VALIDAÇÃO
  // -------------------------------

  // Verifica se algum valor não foi convertido corretamente
  if (num1 == null || num2 == null) {
    print('Erro: Digite números válidos.');

    // "return" encerra o programa imediatamente
    return;
  }


  // -------------------------------
  // PROCESSAMENTO
  // -------------------------------

  // Variável que armazenará o resultado final
  double resultado;

  try {
    // O switch analisa qual operação o usuário escolheu
    // trim() remove espaços extras (ex: " + ")
    switch (operacao?.trim()) {

      case '+':
        // Chama a função soma
        resultado = soma(num1, num2);
        break;

      case '-':
        // Chama a função subtração
        resultado = subtracao(num1, num2);
        break;

      case '*':
        // Chama a função multiplicação
        resultado = multiplicacao(num1, num2);
        break;

      case '/':
        // Chama a função divisão
        // Pode lançar erro (se dividir por zero)
        resultado = divisao(num1, num2);
        break;

      default:
        // Caso o usuário digite algo inválido
        print('Operação inválida. Use apenas +, -, * ou /.');
        return;
    }

    // -------------------------------
    // SAÍDA DE DADOS
    // -------------------------------

    // Exibe o resultado da operação
    print('Resultado: $num1 $operacao $num2 = $resultado');

  } catch (e) {
    // Se acontecer algum erro dentro do try (ex: divisão por zero),
    // ele será capturado aqui

    print('Erro: ${e.toString()}');
  }
}