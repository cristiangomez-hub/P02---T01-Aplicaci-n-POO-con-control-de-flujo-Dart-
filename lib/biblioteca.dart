import 'dart:io';
import 'libro.dart';

class Biblioteca {

  List<Libro>biblioteca = [];

  void agregarLibro(){
    stdout.write('Ingrese la cantidad de libros que desee agregar: ');
    int cantidad = int.parse(stdin.readLineSync()!);

    if (cantidad > 0) {
      for (int i = 0; i < cantidad; i++) {
        stdout.write('Ingresa el título del libro: ');
        String titulo = (stdin.readLineSync()!);

        stdout.write('Ingresa el nombre del autor del libro: ');
        String autor = (stdin.readLineSync()!);

        print('El libro "$titulo" escrito por el autor $autor, ha sido agregado correctamente');
        biblioteca.add(Libro(titulo, autor));
      }
    }
  }

  void quitarLibro(){
    stdout.write('Ingresa el líbro que desee eliminar: ');
    String titulo = stdin.readLineSync()!;

    biblioteca.removeWhere((libro) => libro.titulo == titulo);

    print('El libro "$titulo" ha sido eliminado con éxito');
  }

  void inverntario(){
    if(biblioteca.isEmpty){
      print('No hay libros en existencia');
    }else {
      for (var i = 0; i < biblioteca.length; i++) {
        print('${i+1}. ${biblioteca[i].titulo} - ${biblioteca[i].autor}');
      }
    }
  }
}