import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool cambiar = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Actividad Animación 🤩"),
          backgroundColor: const Color.fromARGB(255, 247, 186, 223),
          foregroundColor: Colors.white,
        ),
        body: Stack(
          children: [
            // Controla el movimiento de posición a la esquina
            AnimatedAlign(
              duration: const Duration(seconds: 1),
              curve: Curves.easeInOut,
              alignment: cambiar ? Alignment.topLeft : Alignment.center,
              child: Padding(
                // Usamos .all para que no toque los bordes al estar en la esquina
                padding: const EdgeInsets.all(20.0),
                child: AnimatedContainer(
                  duration: const Duration(seconds: 1),
                  curve: Curves.fastOutSlowIn,
                  width: cambiar ? 180 : 120,
                  height: cambiar ? 180 : 120,
                  decoration: BoxDecoration(
                    color: cambiar ? Colors.pinkAccent : Colors.teal,
                    borderRadius: BorderRadius.circular(
                      cambiar ? 90 : 15, 
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: cambiar ? 20 : 5,
                        spreadRadius: cambiar ? 5 : 0,
                      )
                    ],
                  ),
                ),
              ),
            ),

            // Botón de control
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                // CORRECCIÓN: Usamos .only para especificar el margen inferior
                padding: const EdgeInsets.only(bottom: 50.0),
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      cambiar = !cambiar;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 255, 180, 225),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(cambiar ? "Restablecer" : "Animar a la esquina"),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}