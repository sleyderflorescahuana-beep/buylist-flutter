import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BUY LIST',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: ListaProductos(),
    );
  }
}

class ListaProductos extends StatefulWidget {
  @override
  _ListaProductosState createState() => _ListaProductosState();
}

class _ListaProductosState extends State<ListaProductos> {
  List<String> productos = [];
  TextEditingController controlador = TextEditingController();

  void agregarProducto() {
    if (controlador.text.isNotEmpty) {
      setState(() {
        productos.add(controlador.text);
        controlador.clear();
      });
    }
  }

  void eliminarProducto(int index) {
    setState(() {
      productos.removeAt(index);
    });
  }

  void compartirLista() {
    if (productos.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No hay productos para compartir')),
      );
    } else {
      String contenido = '🛒 Mi lista de productos:\n\n';
      for (var p in productos) {
        contenido += '• $p\n';
      }
      Share.share(contenido);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.shopping_cart, color: Colors.white),
            SizedBox(width: 10),
            Text('Lista de Productos', style: TextStyle(color: Colors.white)),
          ],
        ),
        backgroundColor: Colors.indigo,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'Compartir') compartirLista();
            },
            itemBuilder: (BuildContext context) {
              return {'Guardar', 'Compartir'}.map((String choice) {
                return PopupMenuItem<String>(
                  value: choice,
                  child: Text(choice),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: controlador,
              decoration: InputDecoration(
                labelText: 'Ingrese un producto',
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: agregarProducto,
              icon: Icon(Icons.add),
              label: Text('Agregar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                minimumSize: Size(double.infinity, 48),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: productos.isEmpty
                  ? Center(
                child: Text(
                  'Tu lista está vacía 😴',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              )
                  : ListView.builder(
                itemCount: productos.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: Icon(Icons.label, color: Colors.indigo),
                      title: Text(
                        productos[index],
                        style: TextStyle(fontSize: 18),
                      ),
                      trailing: IconButton(
                        icon: Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () => eliminarProducto(index),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}