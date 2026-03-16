import 'dart:io';
import 'package:actializacion_aplicacion_poo/biblioteca.dart';

void main() {
  Biblioteca biblioteca = Biblioteca();

  bool salir = false;

  while (salir == false) {
    stdout.write('Bienvenido a la Biblioteca');
    stdout.write(
      '\n1) Agregar libro \n2) Quitar libro \n3) Inventario \n4) Salir \n\nSeleccione la opción que desee realizar: ',
    );
    int accion = int.parse(stdin.readLineSync()!);

    switch (accion) {
      case 1:
        biblioteca.agregarLibro();
        break;
      case 2:
        biblioteca.quitarLibro();
        break;
      case 3:
        biblioteca.inverntario();
        break;
      case 4:
        print('Saliendo del programa');
        salir = true;
      default:
        print('Favor de ingresar una opción válida');
    }
  }
}
