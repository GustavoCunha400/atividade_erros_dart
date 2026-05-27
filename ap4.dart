import 'dart:io';
abstract class Arquivo {
	void abrir();
}
class ArquivoTexto implements Arquivo {
	final String _nome;
	ArquivoTexto(this._nome);
	@override
	void abrir() {
		try {
			// Simula a abertura do arquivo. Aqui podemos simular falha se o nome contiver 'erro'.
			print('Abrindo arquivo $_nome...');
			if (_nome.toLowerCase().contains('erro')) {
				throw Exception('Falha simulada ao abrir');
			}
			print('Arquivo $_nome aberto com sucesso.');
		} catch (e) {
			throw Exception('Erro ao abrir o arquivo $_nome');
		}
	}
}
void main() {
	try {
		stdout.write('Digite o nome do arquivo: ');
		String? nome = stdin.readLineSync();
		if (nome == null || nome.trim().isEmpty) {
			throw FormatException('Nome inválido');
		}

		final arquivo = ArquivoTexto(nome.trim());
		try {
			arquivo.abrir();
		} catch (e) {
			rethrow;
		}
	} on FormatException {
		print('Entrada invalida. Digite um nome valido.');
	} catch (e) {
		print(e);
	} finally {
		print('Fim do programa');
	}
}

