import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/app/auth_service.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/components/animated_carrousel_background.dart';
import 'package:astro_wiki/views/home_view.dart';
import 'package:astro_wiki/views/login_view.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _apellidosController = TextEditingController();
  final TextEditingController _correoController = TextEditingController();
  final TextEditingController _usuarioController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;

  Future<void> _registerUser() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    final url = Uri.parse("https://api-astro-03bv.onrender.com/registrar");
    final body = jsonEncode({
      "nombre": _nombreController.text.trim(),
      "apellidos": _apellidosController.text.trim(),
      "correo": _correoController.text.trim(),
      "nombre_usuario": _usuarioController.text.trim(),
      "password": _passwordController.text,
      "avatar": "asset/avatars/avatar-1.png",
      "fondo": "asset/fondos/background-1.png",
      "color": 0xFF000000,
      "experiencia": 0
    });

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: body,
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Usuario registrado correctamente")),
        );

        AuthService.login(data.correo, data.password);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomeView()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data['message'] ?? "Error al registrar")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error de conexión: $e")),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _apellidosController.dispose();
    _correoController.dispose();
    _usuarioController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          AnimatedCarouselBackground(images: [
            AppUrl().buildPathBackgroundLogin('andromeda'),
            AppUrl().buildPathBackgroundLogin('M42'),
            AppUrl().buildPathBackgroundLogin('pleyades'),
            AppUrl().buildPathBackgroundLogin('M57'),
            AppUrl().buildPathBackgroundLogin('saturno'),
          ]),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  TextFormField(
                    controller: _nombreController,
                    decoration: const InputDecoration(labelText: "Nombre", labelStyle: TextStyles.light, border: OutlineInputBorder()),
                    style: TextStyles.light,
                    validator: (value) =>
                        value!.isEmpty ? "Ingresa tu nombre" : null,
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _apellidosController,
                    decoration: const InputDecoration(labelText: "Apellidos", labelStyle: TextStyles.light, border: OutlineInputBorder()),
                    style: TextStyles.light,
                    validator: (value) =>
                        value!.isEmpty ? "Ingresa tus apellidos" : null,
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _correoController,
                    decoration: const InputDecoration(labelText: "Correo", labelStyle: TextStyles.light, border: OutlineInputBorder()),
                    style: TextStyles.light,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) =>
                        value!.isEmpty ? "Ingresa tu correo" : null,
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _usuarioController,
                    decoration: const InputDecoration(labelText: "Nombre de usuario", labelStyle: TextStyles.light, border: OutlineInputBorder()),
                    style: TextStyles.light,
                    validator: (value) =>
                        value!.isEmpty ? "Ingresa un nombre de usuario" : null,
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _passwordController,
                    decoration: const InputDecoration(labelText: "Contraseña", labelStyle: TextStyles.light, border: OutlineInputBorder()),
                    style: TextStyles.light,
                    obscureText: true,
                    validator: (value) =>
                        value!.length < 6 ? "Mínimo 6 caracteres" : null,
                  ),
                  const SizedBox(height: 10),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => LoginView()),
                    );
                    },
                    child: Text('Ya tengo cuenta', style: TextStyles.link,)
                  ),
                  const SizedBox(height: 10),
                  _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _registerUser,
                      child: const Text("Registrar"),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
