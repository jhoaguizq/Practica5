import 'package:flutter/material.dart';
import 'package:paisesgui/ui/screens/continentes_screen.dart';

class LauncherScreen extends StatefulWidget {
  const LauncherScreen({
    super.key,
  });

  @override
      LauncherScreenFormState createState() {
      return LauncherScreenFormState();
    }
}
  class LauncherScreenFormState extends State<LauncherScreen> {

      final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
      final TextEditingController _controlador = TextEditingController();
      final TextEditingController _controladorPass = TextEditingController();
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Iniciar Sesión',
                    style: const TextStyle(
                          color: Color.fromARGB(255, 0, 0, 0),
                          fontWeight: FontWeight.bold,
                          fontSize: 32
                        ),
                  ),
                  const SizedBox(height: 24),
                  createEmailFormField(),
                  const SizedBox(height: 16),
                  createPasswordFormField(),
                  createSubmitButton(context),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
  }

    @override
    void initState() {
      super.initState();
      // Inicializamos el texto del controlador
      _controlador.text = "";
      _controladorPass.text = "";
    }
    @override
    void dispose() {
      // Liberamos el controlador cuando el widget se elimine
      _controlador.dispose();
      _controladorPass.dispose();

      super.dispose();
    }
    

  TextFormField createEmailFormField() {
    // Crea el widget de tipo TextFormField
    return TextFormField(
      // Definimos el controlador
      controller: _controlador,
      // Con la propiedad validator definimos las validaciones
      validator: (value) {
        if (value?.isEmpty ?? true) {
          return 'La dirección de correo no puede estar vacia';
        }
        // Expresión regular para validar un correo electrónico
        final regexCorreo = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

        // Validación del correo con la expresión regular
        if (!regexCorreo.hasMatch(value ?? "")) {
          return 'La dirección de correo no es válida';
        }
        return null;
      },

      decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          icon: const Icon(Icons.email),
          labelText: "Dirección de correo",
      ),
    );
  }

  TextFormField createPasswordFormField() {
    return TextFormField(
      // Definimos el controlador
      controller: _controladorPass,
      // Con la propiedad validator definimos las validaciones
      validator: (value) {
        if (value?.isEmpty ?? true) {
          return 'La contraseña no puede estar vacia';
        }
        return null;
      },
          keyboardType: TextInputType.text,
          maxLength: 4,
          obscureText: true,
          obscuringCharacter: "*",
          //readOnly: true,
          decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              icon: const Icon(Icons.lock),
              labelText: 'Constraseña',
              )
    );
  }

  Widget createSubmitButton(BuildContext context)
  {

    const usuarioCorrecto = 'totus@gmail.com';
    const contrasenaCorrecta = '1234';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: ElevatedButton(
        onPressed: () {
          if (!(_formKey.currentState?.validate() ?? false)) {
            return;
          }

          if (_controlador.text == usuarioCorrecto && _controladorPass.text == contrasenaCorrecta) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ContinentesScreen(),
              ),
            );
            return;
          }

          showDialog<void>(
            context: context,
            builder: (dialogContext) {
              return AlertDialog(
                title: const Text('Error'),
                content: const Text(
                  'El usuario o la contraseña son incorrectas',
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                    child: const Text('Volver'),
                  ),
                  TextButton(
                    onPressed: () {
                      _controlador.text = usuarioCorrecto;
                      _controladorPass.text = contrasenaCorrecta;
                      Navigator.pop(dialogContext);
                    },
                    child: const Text('Rellenar usuario'),
                  ),
                ],
              );
            },
          );
        },
        child: const Text('Iniciar sesión'),
      ),
    ); 
  }
}