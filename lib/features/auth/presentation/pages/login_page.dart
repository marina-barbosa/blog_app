import 'package:blog_app/core/theme/app_pallete.dart';
import 'package:blog_app/features/auth/presentation/widgets/auth_field.dart';
import 'package:blog_app/features/auth/presentation/widgets/auth_gradient_button.dart';
import 'package:blog_app/features/auth/presentation/widgets/auth_title.dart';
import 'package:blog_app/features/auth/presentation/pages/signup_page.dart'; // Ensure this is the correct path to SignUpPage
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  static MaterialPageRoute<dynamic> route() => MaterialPageRoute(builder: (context) => const LoginPage());
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AuthTitle(title: 'Entrar'),
              SizedBox(height: 30),
              AuthField(hintText: 'Email', controller: emailController,),
              SizedBox(height: 15),
              AuthField(hintText: 'Senha', controller: passwordController, isObscureText: true,),
              SizedBox(height: 20),
              AuthGradientButton(text: "Entrar"),
              SizedBox(height: 30),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    SignUpPage.route()
                  );
                },
                child: Text.rich(
                  TextSpan(
                    text: 'Não tem uma conta? ',
                    style: Theme.of(context).textTheme.titleMedium,
                    children: [
                      TextSpan(
                        text: 'Cadastre-se.',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppPallete.gradient2),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
