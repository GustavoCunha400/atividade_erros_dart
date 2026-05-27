import 'dart:io';
void main() {
  void converter(String input) {
	try {
		int value = int.parse(input);
		print('Numero digitado: $value');
	} on FormatException {
		print('Entrada invalida. Insira apenas números inteiros.');
	} catch (e) {
		print('Entrada invalida. Insira apenas números inteiros.');
	}
}
	stdout.write('Digite um número inteiro: ');
	String? input = stdin.readLineSync();
	if (input == null) {
		print('Entrada invalida. Insira apenas números inteiros.');
		return;
	}
	converter(input.trim());
}

