// Importa la librería principal de Material Design de Flutter.
import 'package:flutter/material.dart';
// Importa la pantalla de aplicación que está en la carpeta diseno.
import 'package:tarea_s8_p5_grupo3/diseno/aplicacion.dart';

// Define la clase LoginScreen que es un StatefulWidget porque maneja estado (texto).
class LoginScreen extends StatefulWidget {
  // Constructor de la clase con la llave (key) requerida.
  final String? usuario;
  const LoginScreen({super.key, this.usuario});

  // Crea el estado del widget llamando a la clase privada _LoginScreenState.
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// Clase privada que contiene la lógica y el estado del Login.
class _LoginScreenState extends State<LoginScreen> {
  // Controlador para el campo de texto del usuario.
  final TextEditingController _usuarioCtrl = TextEditingController();
  // Controlador para el campo de texto de la contraseña.
  final TextEditingController _contrasenaCtrl = TextEditingController();

  // Método que se ejecuta cuando el widget se destruye (para liberar memoria).
  @override
  void dispose() {
    // Libera el controlador del usuario.
    _usuarioCtrl.dispose();
    // Libera el controlador de la contraseña.
    _contrasenaCtrl.dispose();
    // Llama al dispose de la clase padre para completar la limpieza.
    super.dispose();
  }

  // Método que valida las credenciales y hace la navegación.
  void _validarLogin() {
    // Guarda el texto ingresado en el campo usuario en una variable String.
    final String usuario = _usuarioCtrl.text;
    // Guarda el texto ingresado en el campo contraseña en una variable String.
    final String contrasena = _contrasenaCtrl.text;

    // Verifica si el usuario y contraseña coinciden con los valores permitidos.
    if (usuario == 'GRUPO3' && contrasena == '1234') {
      // Navega a la pantalla AplicacionScreen usando el Navigator (push).
      Navigator.push(
        context,
        // MaterialPageRoute define la transición de la pantalla.
        MaterialPageRoute(
          // IMPORTANTE (Taller 8): Se elimina el 'const' y se pasa el usuario escrito en el controlador.
          builder: (context) => AplicacionScreen( usuario: usuario),
        ),
      );
    } else {
      // Si los datos son incorrectos, muestra un mensaje flotante (SnackBar).
      ScaffoldMessenger.of(context).showSnackBar(
        // Contenido del mensaje de error con estilo rojo.
        const SnackBar(
          content: Text(
            'Usuario o Contraseña Incorrecto',
            style: TextStyle(color: Colors.red, fontFamily: 'serif', fontSize: 18),
          ),
        ),
      );
    }
  }

  // Método que construye la interfaz visual del Login.
  @override
  Widget build(BuildContext context) {
    // Retorna la estructura base de la pantalla (Scaffold).
    return Scaffold(
      // Barra superior de la aplicación.
      appBar: AppBar(
        // Color de fondo de la barra (azul).
        backgroundColor: Colors.blue,
        // Centra el título en la barra.
        centerTitle: true,
        // Título de la barra de color blanco.
        title: const Text('Inicio De Sesión', style: TextStyle(color: Colors.white, fontFamily: 'serif')),
      ),
      // Cuerpo de la pantalla con un Padding (margen interior).
      body: Padding(
        // Margen de 25 píxeles en todos los lados.
        padding: const EdgeInsets.all(25),
        // Columna para apilar los elementos verticalmente.
        child: Column(
          // Centra el contenido verticalmente en la pantalla.
          mainAxisAlignment: MainAxisAlignment.center,
          // Lista de hijos de la columna.
          children: [
            // Primer campo de texto para el Usuario.
            TextField(
              // Asigna el controlador para obtener el texto.
              controller: _usuarioCtrl,
              // Decoración del campo de texto.
              decoration: const InputDecoration(
                // Borde redondeado alrededor del campo.
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
                // Etiqueta que se muestra dentro del campo.
                labelText: 'Usuario',
                // Texto de ayuda que se muestra cuando está vacío.
                hintText: 'Ingrese su Usuario',
                // Ícono de persona a la izquierda.
                prefixIcon: Icon(Icons.person),
              ),
            ),
            // Espacio vertical de 30 píxeles.
            const SizedBox(height: 30),
            // Segundo campo de texto para la Contraseña.
            TextField(
              // Asigna el controlador para obtener el texto.
              controller: _contrasenaCtrl,
              // Decoración del campo de texto.
              decoration: const InputDecoration(
                // Borde redondeado alrededor del campo.
                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
                // Etiqueta que se muestra dentro del campo.
                labelText: 'Contraseña',
                // Texto de ayuda que se muestra cuando está vacío.
                hintText: 'Ingrese su Contraseña',
                // Ícono de candado a la izquierda.
                prefixIcon: Icon(Icons.lock),
              ),
              // Oculta el texto ingresado (puntos en lugar de letras).
              obscureText: true,
            ),
            // Espacio vertical de 80 píxeles.
            const SizedBox(height: 80),
            // Botón elevado para iniciar sesión.
            ElevatedButton(
              // Estilo personalizado del botón.
              style: ElevatedButton.styleFrom(
                // Color de fondo azul.
                backgroundColor: Colors.blue,
                // Forma redondeada del botón.
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                // Espaciado interno del botón.
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 10),
              ),
              // Acción que se ejecuta al presionar el botón (llama a _validarLogin).
              onPressed: _validarLogin,
              // Texto que muestra el botón.
              child: const Text(
                'Iniciar Sesión',
                style: TextStyle(color: Colors.white, fontFamily: 'serif', fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}