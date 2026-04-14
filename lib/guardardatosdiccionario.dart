import 'claseproducto.dart';
import 'diccionarioproducto.dart';

class GuardarDatosDiccionario {
  static void agregarProducto(String nombre, double precio, String descripcion) {
    // Generar ID automático basado en la longitud de la lista
    int nuevoId = datosproducto.length + 1;
    
    Producto nuevo = Producto(
      id: nuevoId,
      nombre: nombre,
      precio: precio,
      descripcion: descripcion,
    );
    
    datosproducto.add(nuevo);
  }
}