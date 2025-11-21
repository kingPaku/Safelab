import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const String kAdminUrl =
    String.fromEnvironment('ADMIN_URL', defaultValue: 'https://admin.safelab.dev');

class InfoAdmin extends StatelessWidget {
  const InfoAdmin({super.key});

  Future<void> _openAdmin() async {
    final uri = Uri.parse(kAdminUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Administration')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('L’administration se fait sur l’interface web.'),
            ),
            ElevatedButton(
              onPressed: _openAdmin,
              child: const Text('Ouvrir l’admin web'),
            ),
          ],
        ),
      ),
    );
  }
}



