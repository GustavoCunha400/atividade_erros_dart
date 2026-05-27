import 'dart:math';
abstract class Forma {
	double calcularArea();
}
class Retangulo implements Forma {
	final double _base;
	final double _altura;

	Retangulo(this._base, this._altura) {
		if (_base <= 0 || _altura <= 0) {
			throw Exception('Dimensões inválidas, informe apenas valores positivos maiores que zero');
		}
	}

	@override
	double calcularArea() => _base * _altura;
}
void main() {
	final rand = Random();
	// gera valores aleatórios entre 0 (inclusive) e 99 (exclusive)
	final base = rand.nextDouble() * 99;
	final altura = rand.nextDouble() * 99;

	try {
		final r = Retangulo(base, altura);
		final area = r.calcularArea();
		print('Area do retângulo: ${area.toStringAsFixed(2)}');
	} catch (e) {
		print('Exception: ${e.toString()}');
	}
}

