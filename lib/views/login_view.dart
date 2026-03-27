import 'package:astro_wiki/app/app_colors.dart';
import 'package:astro_wiki/app/app_url.dart';
import 'package:astro_wiki/app/auth_service.dart';
import 'package:astro_wiki/app/text_styles.dart';
import 'package:astro_wiki/components/animated_carrousel_background.dart';
import 'package:astro_wiki/views/home_view.dart';
import 'package:astro_wiki/views/register_view.dart';
import 'package:flutter/material.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;

  Future<void> login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    try {
      await AuthService.login(
        emailController.text,
        passwordController.text,
      );

      // Navegar a Home
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeView()),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Credenciales incorrectas")),
      );
    } finally {
      setState(() => isLoading = false);
    }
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
            padding: EdgeInsets.all(24),
            child: Center(
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
          
                    Text("Login",
                      style:
                        TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.light)
                    ),

                    SizedBox(height: 30),
   
                    TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                        labelText: "Email",
                        border: OutlineInputBorder(),
                        labelStyle: TextStyles.light
                      ),
                      style: TextStyles.light,
                      validator: (value) =>
                          value!.isEmpty ? "Ingrese su email" : null,
                    ),
                              
                    SizedBox(height: 20),
                              
                    TextFormField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: "Contraseña",
                        labelStyle: TextStyles.light,
                        border: OutlineInputBorder(),
                      ),
                      style: TextStyles.light,
                      validator: (value) =>
                          value!.length < 6 ? "Mínimo 6 caracteres" : null,
                    ),
                              
                    SizedBox(height: 10),

                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => RegisterView()),
                        );
                      },
                      child: Text('¿No tienes cuenta?', style: TextStyles.link,)
                    ),

                    SizedBox(height: 30),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : login,
                        child: isLoading
                          ? CircularProgressIndicator(color: AppColors.light,)
                          : Text("Ingresar"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
