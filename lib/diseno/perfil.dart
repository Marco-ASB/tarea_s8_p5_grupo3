import 'package:flutter/material.dart';
import 'package:tarea_s8_p5_grupo3/diseno/aplicacion.dart';
import 'package:tarea_s8_p5_grupo3/diseno//inicio.dart';
import 'package:tarea_s8_p5_grupo3/diseno/configuracion.dart';

class PerfilScreen extends StatelessWidget {
  final String usuario;
  const PerfilScreen({super.key, required this.usuario});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue, // Color azul de la captura
        foregroundColor: Colors.white, // Texto blanco
        title: const Text('Perfil Usuario', style: TextStyle(fontFamily: 'serif', fontSize: 20)), // Título de la pantalla

        // Aquí está la modificación: Forzamos el botón del menú
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu), // Ícono de las tres rayitas
            onPressed: () {
              // Busca el Scaffold actual y le ordena abrir el Drawer
              Scaffold.of(context).openDrawer();
            },
          ),
        ),

        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) =>  AplicacionScreen(usuario: usuario,))); // Retorna a AplicacionScreen
            },
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            label: const Text(
              'Regresar',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          )
        ],

      ),


      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero, // Quita margen superior
          children: [
            // Cabecera del menú
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue, // Fondo azul
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Usuario',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'serif'),
                  ),
                ],
              ),
            ),

            // Opción 1: Inicio
            ListTile(
              leading: const Icon(Icons.home), // Ícono
              title: const Text('Inicio'), // Texto
              onTap: () {
                Navigator.pop(context); // Cierra el menú
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => InicioScreen(usuario: usuario))); // Navega a HomeScreen

              },
            ),

            // Opción 2: Perfil
            ListTile(
              leading: const Icon(Icons.person), // Ícono
              title: const Text('Perfil'), // Texto
              onTap: () {
                Navigator.pop(context); // Cierra el menú
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => PerfilScreen(usuario: usuario,))); // Navega a PerfilScreen

              },
            ),

            // Opción 3: Configuración
            ListTile(
              leading: const Icon(Icons.settings), // Ícono
              title: const Text('Configuración'), // Texto
              onTap: () {
                Navigator.pop(context); // Cierra el menú
                Navigator.push(context, MaterialPageRoute(builder: (context) => ConfiguracionScreen(usuario: usuario,))); // Navega a ConfiguracionScreen
              },
            ),

            // Opción 4: Cerrar sesión
            ListTile(
              leading: const Icon(Icons.exit_to_app), // Ícono
              title: const Text('Cerrar sesión'), // Texto
              onTap: () {
                Navigator.pop(context); // 1. Cierra el menú lateral
                Navigator.pop(context); // 2. Cierra la pantalla Aplicación y vuelve al Login

              },
            ),
          ],
        ),

      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Centrado vertical
          children: [
            Icon(Icons.account_circle , size: 100, color: Colors.blue[400]), // Ícono grande de ventana
            const SizedBox(height: 80), // Separador
            const Text(
              'Datos Del Usuario', // Texto de bienvenida
              style: TextStyle(fontSize: 18, color: Colors.black54, fontFamily: 'serif', fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20), // Separador
            Text(
              'Usuario: $usuario', // Texto de bienvenida
              style: const TextStyle(fontSize: 18, color: Colors.black54, fontFamily: 'serif'),
            ),
          ],
        ),
      ),



    );
  }
}
