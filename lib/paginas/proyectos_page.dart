import 'package:flutter/material.dart';
import 'package:myapp/paginas/proyecto_detalle_page.dart';

class ProyectosPage extends StatelessWidget {
  const ProyectosPage({super.key});

  // Lista de imágenes para los proyectos
  final List<String> projectImages = const [
    'https://raw.githubusercontent.com/dariorojas0335/Act13_images/main/proy_4.jpeg',
    'https://raw.githubusercontent.com/dariorojas0335/Act13_images/main/proy_5.jpeg',
    'https://raw.githubusercontent.com/dariorojas0335/Act13_images/main/proy_6.jpeg',
    'https://raw.githubusercontent.com/dariorojas0335/Act13_images/main/proy_7.jpeg',
    'https://raw.githubusercontent.com/dariorojas0335/Act13_images/main/proy_8.jpeg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Proyectos'), // Título de la pantalla
        backgroundColor: Colors.green,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.construction),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: projectImages.length, // Usa la longitud de la lista de imágenes
        itemBuilder: (context, index) {
          final imagePath = projectImages[index];
          // Recreación de las tarjetas del boceto
          return GestureDetector(
            onTap: () {
              // Navega a la pantalla de detalle del proyecto individual
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProyectoDetallePage(imagePath: imagePath), // Pasa la ruta de la imagen
                ),
              );
            },
            child: Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Imagen del proyecto
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[400]!),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Image.network(
                        imagePath, // Usa la imagen de la lista
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.business, size: 50); // Icono de fallback
                        },
                      ),
                    ),
                    const SizedBox(width: 15),
                    // Detalles del proyecto
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Nombre del Proyecto', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          SizedBox(height: 5),
                          Text('Detalles rápidos...', style: TextStyle(color: Colors.grey)),
                          SizedBox(height: 5),
                          Text('Ubicación: Ciudad, País'),
                          SizedBox(height: 5),
                          Text('Estado: En progreso'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
