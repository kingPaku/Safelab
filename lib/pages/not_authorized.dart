import 'package:flutter/material.dart';

class NotAuthorized extends StatelessWidget {
  const NotAuthorized({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accès refusé')),
      body: const Center(child: Text('Vous n’avez pas les droits pour cette page.')),
    );
  }
}



