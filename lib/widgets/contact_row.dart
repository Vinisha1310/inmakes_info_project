import 'package:flutter/material.dart';
import '../app_theme.dart';

class ContactRow extends StatelessWidget {
  final VoidCallback onWhatsApp;
  final VoidCallback onCall;
  final VoidCallback onEmail;
  final VoidCallback onSocial;
  const ContactRow({
    super.key,
    required this.onWhatsApp,
    required this.onCall,
    required this.onEmail,
    required this.onSocial,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.phone),
          color: AppTheme.green,
          onPressed: onWhatsApp,
        ),
        IconButton(
          icon: const Icon(Icons.phone),
          color: AppTheme.orange,
          onPressed: onCall,
        ),
        IconButton(
          icon: const Icon(Icons.email),
          color: Colors.blue,
          onPressed: onEmail,
        ),
        IconButton(
          icon: const Icon(Icons.public),
          color: Colors.purple,
          onPressed: onSocial,
        ),
      ],
    );
  }
}
