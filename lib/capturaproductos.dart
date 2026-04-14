import 'package:flutter/material.dart';
import 'guardardatosdiccionario.dart';

class CapturaProductos extends StatefulWidget {
  @override
  _CapturaProductosState createState() => _CapturaProductosState();
}

class _CapturaProductosState extends State<CapturaProductos> {
  final _nombreCtrl = TextEditingController();
  final _precioCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  void _guardar() {
    if (_nombreCtrl.text.isEmpty || _precioCtrl.text.isEmpty) return;
    
    GuardarDatosDiccionario.agregarProducto(
      _nombreCtrl.text,
      double.parse(_precioCtrl.text),
      _descCtrl.text,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("¡Producto de maquillaje guardado!")),
    );

    _nombreCtrl.clear();
    _precioCtrl.clear();
    _descCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Nuevo producto de Maquillaje")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _crearInput("Nombre del Producto", Icons.brush, _nombreCtrl),
              _crearInput("Precio (\$)", Icons.attach_money, _precioCtrl, tipo: TextInputType.number),
              _crearInput("Descripción", Icons.description, _descCtrl),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: _guardar,
                child: Text("GUARDAR EN DIVINE BEAUTY"),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _crearInput(String label, IconData icon, TextEditingController ctrl, {TextInputType tipo = TextInputType.text}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: TextField(
        controller: ctrl,
        keyboardType: tipo,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.pinkAccent),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
        ),
      ),
    );
  }
}