// Importa la librería fundamental de Flutter para usar Widgets.
import 'package:flutter/material.dart';
// Importa la pantalla de inicio para la navegación del menú.
import 'package:tarea_s8_p5_grupo3/diseno/inicio.dart';
// Importa la pantalla de aplicación para el botón de regresar y el menú.
import 'package:tarea_s8_p5_grupo3/diseno/aplicacion.dart';
// Importa la pantalla de perfil para la navegación del menú.
import 'package:tarea_s8_p5_grupo3/diseno/perfil.dart';
// Importa la pantalla de login para la navegación del menú.
import 'package:tarea_s8_p5_grupo3/diseno/login.dart';

// Define la clase ConfiguracionScreen como StatefulWidget porque los Switch cambian de estado.
class ConfiguracionScreen extends StatefulWidget {
  // Declara la variable final para recibir el usuario.
  final String usuario;

  // Constructor de la clase. Requiere el usuario obligatoriamente.
  const ConfiguracionScreen({super.key, required this.usuario});

  // Crea el estado del widget.
  @override
  State<ConfiguracionScreen> createState() => _ConfiguracionScreenState();
}

// Clase privada que maneja el estado de la pantalla.
class _ConfiguracionScreenState extends State<ConfiguracionScreen> {
  // Variables booleanas para controlar el estado de cada Switch.
  bool _notificaciones = true;
  bool _modoOscuro = false;
  bool _sonido = true;

  // Método que construye la interfaz visual.
  @override
  Widget build(BuildContext context) {
    // Retorna la estructura base de la pantalla.
    return Scaffold(
      // Barra superior de la aplicación.
      appBar: AppBar(
        // Color de fondo azul.
        backgroundColor: Colors.blue,
        // Color del texto e íconos en blanco.
        foregroundColor: Colors.white,
        // Título de la pantalla con la fuente serif.
        title: const Text('Configuración', style: TextStyle(fontFamily: 'serif', fontSize: 20)),
        // Botón del menú forzado con Builder.
        leading: Builder(
          builder: (context) => IconButton(
            // Ícono de las tres rayitas.
            icon: const Icon(Icons.menu),
            // Acción al presionar el ícono.
            onPressed: () {
              // Busca el Scaffold actual y le ordena abrir el Drawer.
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        // Botones de acción a la derecha del AppBar.
        actions: [
          TextButton.icon(
            // Acción del botón regresar.
            onPressed: () {
              // Navega de vuelta a la pantalla principal pasando el usuario.
              Navigator.push(context, MaterialPageRoute(builder: (context) => AplicacionScreen(usuario: widget.usuario)));
            },
            // Ícono de flecha hacia atrás.
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            // Texto del botón.
            label: const Text(
              'Regresar',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          )
        ],
      ),

      // Menú lateral (Drawer).
      drawer: Drawer(
        // Lista vertical de opciones.
        child: ListView(
          // Quita el margen superior por defecto.
          padding: EdgeInsets.zero,
          // Hijos de la lista.
          children: [
            // Cabecera del menú.
            const DrawerHeader(
              // Fondo azul para la cabecera.
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              // Contenido de la cabecera en columna.
              child: Column(
                // Centra el contenido horizontalmente.
                crossAxisAlignment: CrossAxisAlignment.center,
                // Hijos de la columna.
                children: [
                  // Círculo blanco que simula la foto.
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                  ),
                  // Espacio vertical.
                  SizedBox(height: 10),
                  // Texto "Usuario".
                  Text(
                    'Usuario',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'serif'),
                  ),
                ],
              ),
            ),

            // Opción 1: Inicio.
            ListTile(
              // Ícono de casa.
              leading: const Icon(Icons.home),
              // Texto "Inicio".
              title: const Text('Inicio'),
              // Acción al tocar.
              onTap: () {
                // Cierra el menú lateral.
                Navigator.pop(context);
                // Navega a la pantalla de Inicio.
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => InicioScreen(usuario: widget.usuario)));
              },
            ),

            // Opción 2: Perfil.
            ListTile(
              // Ícono de persona.
              leading: const Icon(Icons.person),
              // Texto "Perfil".
              title: const Text('Perfil'),
              // Acción al tocar.
              onTap: () {
                // Cierra el menú lateral.
                Navigator.pop(context);
                // Navega a la pantalla de Perfil pasando el usuario.
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => PerfilScreen(usuario: widget.usuario)));
              },
            ),

            // Opción 3: Configuración.
            ListTile(
              // Ícono de engranaje.
              leading: const Icon(Icons.settings),
              // Texto "Configuración".
              title: const Text('Configuración'),
              // Acción al tocar.
              onTap: () {
                // Cierra el menú lateral (ya estamos en configuración).
                Navigator.pop(context);
              },
            ),

            // Opción 4: Cerrar sesión.
            // Opción 4: Cerrar sesión
            ListTile(
              // El ícono visual del menú
              leading: const Icon(Icons.exit_to_app),
              // El texto visual del menú
              title: const Text('Cerrar sesión'),
              // La acción funcional al tocar
              onTap: () {
                // ESTA ES LA PARTE VISUAL (El cuadro de diálogo flotante)
                showDialog(
                  context: context,
                  barrierDismissible: false, // No se cierra tocando afuera
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: const Text('Cerrar sesion'),
                      content: const Text('¿Deseas cerrar la sesión?'),
                      actions: [
                        // Botón Cancelar (Cierra el cuadro y te deja donde estabas)
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: const Text('CANCELAR', style: TextStyle(color: Colors.grey)),
                        ),
                        // Botón Salir (ESTA ES LA PARTE FUNCIONAL)
                        TextButton(
                          onPressed: () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              // Regresa al Login (usando const si tu login no recibe parámetros)
                              MaterialPageRoute(builder: (context) => const LoginScreen()),
                                  (route) => false, // Borra todo el historial
                            );
                          },
                          child: const Text('SALIR', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),

      // Cuerpo de la pantalla de configuración.
      body: Center(
        // Columna para organizar los elementos.
        child: Column(
          // Centra los elementos verticalmente.
          mainAxisAlignment: MainAxisAlignment.center,
          // Hijos de la columna.
          children: [
            // Ícono de configuración (el sol) con tamaño grande.
            Icon(Icons.settings_brightness, size: 80, color: Colors.blue[400]),
            // Espacio vertical de 20 píxeles.
            const SizedBox(height: 20),
            // Texto de título de la pantalla.
            const Text(
              'Configuración',
              style: TextStyle(fontSize: 18, color: Colors.black54, fontFamily: 'serif', fontWeight: FontWeight.bold),
            ),
            // Espacio vertical de 30 píxeles.
            const SizedBox(height: 30),

            // SwitchListTile para Notificaciones.
            SwitchListTile(
              // Título del switch.
              title: const Text('Notificaciones', style: TextStyle(fontFamily: 'serif')),
              // Valor actual del switch.
              value: _notificaciones,
              // Acción cuando cambia el switch.
              onChanged: (bool value) {
                // Actualiza el estado de la pantalla.
                setState(() {
                  _notificaciones = value;
                });
              },
            ),

            // SwitchListTile para Modo oscuro.
            SwitchListTile(
              // Título del switch.
              title: const Text('Modo oscuro', style: TextStyle(fontFamily: 'serif')),
              // Valor actual del switch.
              value: _modoOscuro,

              // Acción cuando cambia el switch.
              onChanged: (bool value) {
                // Actualiza el estado de la pantalla.
                setState(() {
                  _modoOscuro = value;
                });
              },
            ),

            // SwitchListTile para Sonido.
            SwitchListTile(
              // Título del switch.
              title: const Text('Sonido', style: TextStyle(fontFamily: 'serif')),
              // Valor actual del switch.
              value: _sonido,
              // Acción cuando cambia el switch.
              onChanged: (bool value) {
                // Actualiza el estado de la pantalla.
                setState(() {
                  _sonido = value;
                });
              },
            ),


          ],
        ),
      ),
    );
  }
}