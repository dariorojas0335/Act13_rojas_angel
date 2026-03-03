import 'package:flutter/material.dart';

class ProyectoDetallePage extends StatelessWidget {
  final String imagePath;

  const ProyectoDetallePage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Proyecto'), // Título de la pantalla
        backgroundColor: Colors.green,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.construction),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Sección de imagen grande y nombre
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Imagen del proyecto (reemplazar con imagen real)
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[400]!),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Image.network(imagePath, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.business, size: 80); // Icono de fallback
                  }),
                ),
                const SizedBox(width: 15),
                // Nombre del proyecto
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Nombre del Proyecto Completo', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                      SizedBox(height: 5),
                      Text('ID: P12345', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            // Sección de "Detalles" recreando los recuadros del boceto
            const Text('Detalles:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),
            _crearRecuadroDetalle('Descripción detallada del proyecto...', 60),
            _crearRecuadroDetalle('Fecha de inicio: XX/XX/XXXX', 30),
            _crearRecuadroDetalle('Fecha estimada de finalización: XX/XX/XXXX', 30),
            _crearRecuadroDetalle('Presupuesto total:', 30),
            _crearRecuadroDetalle('Responsable del proyecto:', 30),
            const SizedBox(height: 25),
            // Sección de "Cliente" recreando los recuadros del boceto
            const Text('Cliente:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),
            _crearRecuadroDetalle('Nombre del Cliente / Empresa', 30),
            _crearRecuadroDetalle('Contacto:', 30),
            _crearRecuadroDetalle('Información adicional', 30),
          ],
        ),
      ),
    );
  }

  // Función auxiliar para crear los recuadros de texto del boceto
  Widget _crearRecuadroDetalle(String text, double height) {
    return Container(
      width: double.infinity,
      height: height,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[400]!),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(text, style: const TextStyle(fontSize: 14)),
    );
  }
}
