import 'package:flutter/material.dart';
import 'diccionarioproducto.dart';

class VerProductos extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Inventario Divine Beauty")),
      body: datosproducto.isEmpty
          ? Center(child: Text("Aún no hay maquillaje registrado"))
          : ListView.builder(
              itemCount: datosproducto.length,
              itemBuilder: (context, index) {
                final prod = datosproducto[index];
                return Card(
                  margin: EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.pink[100],
                      child: Text("${prod.id}", style: TextStyle(color: Colors.pink)),
                    ),
                    title: Text(prod.nombre, style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(prod.descripcion),
                    trailing: Text("\$${prod.precio}", style: TextStyle(color: Colors.green, fontSize: 18)),
                  ),
                );
              },
            ),
    );
  }
}