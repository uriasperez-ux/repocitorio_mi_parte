import 'dart:io';
import 'dart:math';

void main(List<String> args) {
  // binario a decimal.
  print('Ingrese un número binario:');
  int binario = int.parse(stdin.readLineSync()!);

  int decimal = 0;
  int posicion = 0;

  while (binario > 0) {
    int digito = binario % 10;
    decimal = decimal + digito * pow(2, posicion).toInt();
    binario = binario ~/ 10;
    posicion = posicion + 1;
  }
  print('El número decimal es: $decimal');
}
