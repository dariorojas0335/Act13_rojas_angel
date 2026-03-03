import 'package:flutter/material.dart';
import 'package:myapp/paginas/proyectos_page.dart';

class NavDrawer extends StatelessWidget {
  const NavDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.green,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Dario\'s Buildings', // Título de la cabecera
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
                Icon(
                  Icons.construction,
                  color: Colors.white,
                )
              ],
            ),
          ),
          // Opciones del menú basadas en el boceto
          _crearElementoMenu(Icons.home, 'Inicio', context, () {}),
          _crearElementoMenu(Icons.assignment, 'Proyectos', context, () {
            // Navega a la pantalla de proyectos
            Navigator.push(context, MaterialPageRoute(builder: (context) => const ProyectosPage()));
          }),
          _crearElementoMenu(Icons.group, 'Empleados', context, () {}),
          _crearElementoMenu(Icons.business_center, 'Clientes', context, () {}),
          _crearElementoMenu(Icons.construction, 'Materiales', context, () {}),
          _crearElementoMenu(Icons.local_shipping, 'Maquinaria', context, () {}),
          _crearElementoMenu(Icons.receipt_long, 'Facturas', context, () {}),
          const Divider(), // Línea divisoria
          _crearElementoMenu(Icons.login, 'Login', context, () {}),
          _crearElementoMenu(Icons.person_add, 'Register', context, () {}),
          _crearElementoMenu(Icons.exit_to_app, 'Cerrar sesión', context, () {}),
        ],
      ),
    );
  }

  // Función auxiliar para crear elementos del menú
  Widget _crearElementoMenu(IconData icon, String text, BuildContext context, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(text),
      onTap: () {
        Navigator.pop(context); // Cierra el drawer al tocar
        onTap();
      },
    );
  }
}
