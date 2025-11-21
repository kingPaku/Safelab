import 'package:flutter/material.dart';

class ForceChangePassword extends StatelessWidget {
  const ForceChangePassword({super.key});

  static String routeName = 'force_change_password';
  static String routePath = '/forceChangePassword';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Changer le mot de passe')),
      body: const Center(child: Text('Vous devez changer votre mot de passe.')),
    );
  }
}



