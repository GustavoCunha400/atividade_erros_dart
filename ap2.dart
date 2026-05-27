import 'dart:io';
void main() {
  void validarPar(int numero) {
	if (numero % 2 != 0) {
		throw Exception('Entrada inválida. Insira apenas números pares.');
	}
}

void processarEntrada(String input) {
	try {
		int valor = int.parse(input);
		validarPar(valor);
		print('Entrada correta, você inseriu um número par.');
	} on FormatException {
		print('Exception: Entrada inválida. Insira apenas números pares.');
	} on Exception catch (e) {
		print(e);
	} catch (e) {
		print('Exception: Entrada inválida. Insira apenas números pares.');
	}
}
	stdout.write('Digite um número inteiro: ');
	String? entrada = stdin.readLineSync();
	if (entrada == null) {
		print('Exception: Entrada inválida. Insira apenas números pares.');
		return;
	}
	processarEntrada(entrada.trim());
}

