import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(PuntosApp());
}

class PuntosApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Puntos App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: PuntosScreen(),
    );
  }
}

class PuntosScreen extends StatefulWidget {
  @override
  _PuntosScreenState createState() => _PuntosScreenState();
}

class _PuntosScreenState extends State<PuntosScreen> {
  List<String> nombres = [];
  String selectedNombre = '';

  @override
  void initState() {
    super.initState();
    fetchNombres();
  }

  fetchNombres() async {
    final response = await http
        .get(Uri.parse('https://well-shortly-hawk.ngrok-free.app/api/puntos'));
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      setState(() {
        nombres = data.map((item) => item['nombre'].toString()).toList();
      });
    } else {
      throw Exception('Failed to load nombres');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Puntos App'),
      ),
      body: nombres.isEmpty
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: <Widget>[
                DropdownButton<String>(
                  value: selectedNombre.isEmpty ? null : selectedNombre,
                  hint: Text('Selecciona un nombre'),
                  items: nombres.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      selectedNombre = newValue!;
                    });
                  },
                ),
                ElevatedButton(
                  onPressed: selectedNombre.isEmpty
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  DetallesScreen(nombre: selectedNombre),
                            ),
                          );
                        },
                  child: Text('Continuar'),
                ),
              ],
            ),
    );
  }
}

class DetallesScreen extends StatefulWidget {
  final String nombre;

  DetallesScreen({required this.nombre});

  @override
  _DetallesScreenState createState() => _DetallesScreenState();
}

class _DetallesScreenState extends State<DetallesScreen> {
  int puntos = 0;

  @override
  void initState() {
    super.initState();
    fetchPuntos();
  }

  fetchPuntos() async {
    final response = await http.get(Uri.parse(
        'https://well-shortly-hawk.ngrok-free.app/api/puntos/${widget.nombre}'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        puntos = data['cantidad'];
      });
    } else {
      throw Exception('Failed to load puntos');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalles de ${widget.nombre}'),
      ),
      body: Center(
        child: Column(
          children: <Widget>[
            Text('Puntos: $puntos'),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          TransferirScreen(from: widget.nombre)),
                );
              },
              child: Text('Transferir'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => RobarScreen(to: widget.nombre)),
                );
              },
              child: Text('Robar'),
            ),
          ],
        ),
      ),
    );
  }
}

class TransferirScreen extends StatefulWidget {
  final String from;

  TransferirScreen({required this.from});

  @override
  _TransferirScreenState createState() => _TransferirScreenState();
}

class _TransferirScreenState extends State<TransferirScreen> {
  final TextEditingController cantidadController = TextEditingController();
  List<String> nombres = [];
  String? to;

  @override
  void initState() {
    super.initState();
    fetchNombres();
  }

  Future<void> fetchNombres() async {
    final response = await http
        .get(Uri.parse('http://well-shortly-hawk.ngrok-free.app/api/puntos'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      setState(() {
        nombres = data.map((item) => item['nombre'] as String).toList();
      });
    } else {
      throw Exception('Failed to load nombres');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Transferir puntos de ${widget.from}'),
      ),
      body: Column(
        children: <Widget>[
          DropdownButton<String>(
            value: to,
            hint: Text('Selecciona un nombre'),
            items: nombres.map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                to = newValue;
              });
            },
          ),
          TextField(
            controller: cantidadController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'Cantidad de puntos'),
          ),
          ElevatedButton(
            onPressed: () async {
              final response = await http.post(
                Uri.parse(
                    'https://well-shortly-hawk.ngrok-free.app/api/transferir'),
                headers: <String, String>{
                  'Content-Type': 'application/json; charset=UTF-8',
                },
                body: jsonEncode(<String, dynamic>{
                  'from': widget.from,
                  'to': to,
                  'cantidad': int.parse(cantidadController.text),
                }),
              );

              if (response.statusCode == 200) {
                // Transferencia exitosa
                Navigator.pop(context);
              } else {
                // Error en la transferencia
                throw Exception('Failed to transfer puntos');
              }
            },
            child: Text('Confirmar'),
          ),
        ],
      ),
    );
  }
}

class RobarScreen extends StatefulWidget {
  final String to;

  RobarScreen({required this.to});

  @override
  _RobarScreenState createState() => _RobarScreenState();
}

class _RobarScreenState extends State<RobarScreen> {
  final TextEditingController cantidadController = TextEditingController();
  List<String> nombres = [];
  String? from;

  @override
  void initState() {
    super.initState();
    fetchNombres();
  }

  Future<void> fetchNombres() async {
    final response = await http
        .get(Uri.parse('http://well-shortly-hawk.ngrok-free.app/api/puntos'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      setState(() {
        nombres = data.map((item) => item['nombre'] as String).toList();
      });
    } else {
      throw Exception(
          'Failed to load nombres: ${response.statusCode} ${response.body}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Robar puntos a ${widget.to}'),
      ),
      body: Column(
        children: <Widget>[
          DropdownButton<String>(
            value: from,
            hint: Text('Selecciona un nombre'),
            items: nombres.map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                from = newValue;
              });
            },
          ),
          TextField(
            controller: cantidadController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'Cantidad de puntos'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (from == null) {
                print('No se ha seleccionado un "from"');
                return;
              }

              if (cantidadController.text.isEmpty) {
                print('La cantidad está vacía');
                return;
              }

              final cantidad = int.tryParse(cantidadController.text);
              if (cantidad == null) {
                print('La cantidad no es un número válido');
                return;
              }

              final datos = <String, dynamic>{
                'from': from,
                'to': widget.to,
                'cantidad': cantidad,
              };
              print('Datos enviados: $datos');

              try {
                final response = await http.post(
                  Uri.parse(
                      'https://well-shortly-hawk.ngrok-free.app/api/robar'),
                  headers: <String, String>{
                    'Content-Type': 'application/json; charset=UTF-8',
                  },
                  body: jsonEncode(datos),
                );

                if (response.statusCode == 200) {
                  // Robo exitoso
                  Navigator.pop(context);
                } else {
                  // Error en el robo
                  print(
                      'Error en el robo: ${response.statusCode} ${response.body}');
                  throw Exception(
                      'Failed to rob puntos: ${response.statusCode} ${response.body}');
                }
              } catch (e) {
                // Captura cualquier otro error
                print('Excepción al realizar el robo: $e');
                throw Exception('Failed to rob puntos: $e');
              }
            },
            child: Text('Confirmar'),
          ),
        ],
      ),
    );
  }
}
