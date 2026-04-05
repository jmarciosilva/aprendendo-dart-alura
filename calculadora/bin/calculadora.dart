import 'dart:io';

void main() {
  // ================================
  // ENTRADA DE DADOS
  // ================================

  // Solicita o primeiro número ao usuário
  print('Digite o primeiro número:');
  var numero1 = stdin.readLineSync();

  // Solicita o segundo número ao usuário
  print('Digite o segundo número:');
  var numero2 = stdin.readLineSync();

  // Solicita a operação matemática
  print('Digite a operação (+, -, *, /):');
  var operacao = stdin.readLineSync();

  // ================================
  // VALIDAÇÃO E CONVERSÃO
  // ================================

  // Converte os valores digitados para double
  // Caso não seja possível converter, retorna null
  var num1 = double.tryParse(numero1 ?? '');
  var num2 = double.tryParse(numero2 ?? '');

  // Verifica se algum dos valores é inválido
  if (num1 == null || num2 == null) {
    print('Entrada inválida. Por favor, digite números válidos.');
    return; // Encerra o programa
  }

  // ================================
  // PROCESSAMENTO (CÁLCULO)
  // ================================

  // Variável que irá armazenar o resultado final
  double resultado;

  // Remove espaços extras da operação (boa prática)
  switch (operacao?.trim()) {
    case '+':
      // Soma
      resultado = num1 + num2;
      break;

    case '-':
      // Subtração
      resultado = num1 - num2;
      break;

    case '*':
      // Multiplicação
      resultado = num1 * num2;
      break;

    case '/':
      // Divisão com validação de divisão por zero
      if (num2 == 0) {
        print('Erro: Divisão por zero não é permitida.');
        return; // Encerra o programa
      }
      resultado = num1 / num2;
      break;

    default:
      // Caso o usuário digite uma operação inválida
      print('Operação inválida. Use apenas +, -, * ou /.');
      return; // Encerra o programa
  }

  // ================================
  // SAÍDA DE DADOS
  // ================================

  // Exibe o resultado da operação
  print('O resultado de $num1 $operacao $num2 é: $resultado');
}
