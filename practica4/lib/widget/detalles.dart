/*import 'package:flutter/material.dart';

class Detalles extends StatefulWidget{
  final String clave;
  final String nombre;
  final String correo;
  const Detalles({
    super.key,
    required this.clave,
    required this.nombre,
    required this.correo
    });

  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}
class Clase extends State<Detalles>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalles'),
        backgroundColor: const Color.fromARGB(255, 145, 0, 150),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            children: [
              Text('${widget.clave}',style: TextStyle(
                fontSize: 15,
              ),
              ),
              Text('${widget.nombre}',style: TextStyle(
                fontSize: 15,
              ),
              ),
              Text('${widget.correo}',style: TextStyle(
                fontSize: 15,
              ),
              ),
            ],
          ),
          ),
      ),
    );
  }

}*/

import 'package:flutter/material.dart';

class Detalles extends StatefulWidget {
  final String clave;
  final String nombre;
  final String correo;

  const Detalles({
    super.key,
    required this.clave,
    required this.nombre,
    required this.correo,
  });

  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Clase extends State<Detalles> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalles'),
        backgroundColor: const Color.fromARGB(255, 90, 0, 117),
      ),
      body: Center(
        child: Card(
          elevation: 10, // profundidad de la sombra
          shadowColor: const Color.fromARGB(255, 135, 0, 246),// color de la sombra
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          margin: const EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.all(100),
            child: Column(
              mainAxisSize: MainAxisSize.min, // centra el contenido(min al tamaño de el contenido)
              children: [
                // Imagen de internet
                const CircleAvatar(
                  radius: 100, // tamaño del circulo
                  backgroundImage: NetworkImage(
                    'https://cdn-icons-png.flaticon.com/512/10813/10813372.png', 
                  ),
                ),
                const SizedBox(height: 20),// espacio entre la imagen y el texto

                // Datos dentro del card
                Text(
                  'Clave: ${widget.clave}',
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 10),
                Text(
                  '${widget.nombre}',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  '${widget.correo}',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}