import 'package:flutter/material.dart';
import 'package:myapp/paginas/nav_drawer.dart';
import 'package:myapp/paginas/proyecto_detalle_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Rutas de las imágenes
  final String mainImage = 'https://raw.githubusercontent.com/dariorojas0335/Act13_images/refs/heads/main/proy_4.jpeg';
  final String recentProject1 = 'https://raw.githubusercontent.com/dariorojas0335/Act13_images/main/proy_2.jpeg';
  final String recentProject2 = 'https://raw.githubusercontent.com/dariorojas0335/Act13_images/main/proy_3.jpeg';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const NavDrawer(), // Vincula el menú lateral
      appBar: AppBar(
        title: const Text('Dario\'s Buildings'), // Título de la barra de herramientas
        backgroundColor: Colors.green,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.construction),
          ),
        ],
        // Flutter crea automáticamente el icono de hamburguesa si 'drawer' está presente.
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Imagen Principal
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(mainImage), // Usa la imagen principal definida
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.4), 
                    BlendMode.darken
                  ),
                ),
                border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
              ),
              child: const Center(
                child: Icon(Icons.construction, color: Colors.white, size: 80),
              ),
            ),
            const SizedBox(height: 20),

            // 2. Sección de Últimos Proyectos
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Últimos Proyectos Realizados',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 10),

            // 3. Lista de Proyectos (2 últimos)
            _buildProjectCard(context, 'Casa Moderna en la Montaña', recentProject1, 'Finalizado'),
            _buildProjectCard(context, 'Edificio de Oficinas Central', recentProject2, 'En progreso'),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Widget para construir las tarjetas de proyecto
  Widget _buildProjectCard(BuildContext context, String title, String imagePath, String status) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProyectoDetallePage(imagePath: imagePath)),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              // Imagen del proyecto
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.network(
                  imagePath,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.business, size: 50); // Icono de fallback
                  },
                ),
              ),
              const SizedBox(width: 15),
              // Detalles del proyecto
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Detalles rápidos del proyecto...',
                      style: TextStyle(color: Colors.grey),
                    ),
                     const SizedBox(height: 5),
                    Text(
                      'Estado: $status',
                       style: TextStyle(
                        color: status == 'Finalizado' ? Colors.green : Colors.orange,
                        fontWeight: FontWeight.w500
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
