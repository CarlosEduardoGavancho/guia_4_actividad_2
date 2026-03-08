import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

void main() {
  runApp(const MiAppTexto());
}

class MiAppTexto extends StatelessWidget {
  const MiAppTexto({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Actividad 2 - Archivo de Texto',
      theme: ThemeData(primaryColor: const Color.fromARGB(255, 157, 175, 76)),
      home: const PantallaTexto(),
    );
  }
}

class PantallaTexto extends StatefulWidget {
  const PantallaTexto({super.key});

  @override
  State<PantallaTexto> createState() => _PantallaTextoState();
}

class _PantallaTextoState extends State<PantallaTexto> {
  String _contenidoTexto = 'Cargando...';
  bool _cargando = true;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _cargarArchivoTexto();
  }

  Future<void> _cargarArchivoTexto() async {
    try {
      // Cargar el archivo de texto usando rootBundle
      String texto = await rootBundle.loadString('archivo_texto/mis_apuntes.txt');
      setState(() {
        _contenidoTexto = texto;
        _cargando = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Error al cargar el archivo: $e';
        _cargando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lector de Archivo de Texto'),
        backgroundColor: const Color.fromARGB(255, 175, 155, 76),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Contenido del archivo mis_apuntes.txt:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            
            // Mostrar el contenido o estados de carga/error
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.green, width: 2),
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.green.shade50,
                ),
                child: _cargando
                    ? const Center(child: CircularProgressIndicator())
                    : _error.isNotEmpty
                        ? Center(
                            child: Text(
                              _error,
                              style: const TextStyle(color: Colors.red),
                            ),
                          )
                        : SingleChildScrollView(
                            child: Text(
                              _contenidoTexto,
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}