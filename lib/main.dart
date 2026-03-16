import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// principal
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: InicioScreen(),
    );
  }
}

// inicio
class InicioScreen extends StatefulWidget {
  const InicioScreen({super.key});

  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> {

  String mensaje = "Aún no hay número final";

  void irAlContador() async {

    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ContadorScreen(),
      ),
    );

    if (resultado != null) {
      setState(() {
        mensaje = "Número final: $resultado";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Inicio")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              mensaje,
              style: const TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: irAlContador,
              child: const Text("Ir al Contador"),
            )

          ],
        ),
      ),
    );
  }
}

// contador
class ContadorScreen extends StatefulWidget {
  const ContadorScreen({super.key});

  @override
  State<ContadorScreen> createState() => _ContadorScreenState();
}

class _ContadorScreenState extends State<ContadorScreen> {

  int numero = 0;

  void sumar() {
    setState(() {
      numero++;
    });
  }

  void volver() {
    Navigator.pop(context, numero);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contador")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "$numero",
              style: const TextStyle(fontSize: 40),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: sumar,
              child: const Text("Sumar 1"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: volver,
              child: const Text("Volver al Inicio"),
            )

          ],
        ),
      ),
    );
  }
}