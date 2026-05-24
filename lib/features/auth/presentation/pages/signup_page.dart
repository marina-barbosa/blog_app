import 'package:blog_app/core/theme/app_pallete.dart';
import 'package:blog_app/features/auth/presentation/widgets/auth_field.dart';
import 'package:blog_app/features/auth/presentation/widgets/auth_gradient_button.dart';
import 'package:blog_app/features/auth/presentation/widgets/auth_title.dart';
import 'package:flutter/material.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();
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
              AuthTitle(title: 'Criar Conta'),
              SizedBox(height: 30),
              AuthField(hintText: 'Nome'),
              SizedBox(height: 15),
              AuthField(hintText: 'Email'),
              SizedBox(height: 15),
              AuthField(hintText: 'Senha'),
              SizedBox(height: 20),
              AuthGradientButton(text: "Cadastrar"),
              SizedBox(height: 30),
              Text.rich(
                TextSpan(
                  text: 'Já tem uma conta? ',
                  style: Theme.of(context).textTheme.titleMedium,
                  children: [
                    TextSpan(
                      text: 'Faça login',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppPallete.gradient2),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
