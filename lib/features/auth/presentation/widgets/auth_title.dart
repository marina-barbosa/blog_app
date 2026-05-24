import 'package:flutter/material.dart';

class AuthTitle extends StatefulWidget {
  final String title;
  const AuthTitle({super.key, this.title = 'Criar Conta'});

  @override
  State<AuthTitle> createState() => _AuthTitleState();
}

class _AuthTitleState extends State<AuthTitle> {
  @override
  Widget build(BuildContext context) {
    return Text(widget.title, style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold));
  }
}