import 'package:flutter/material.dart';

class CustomProfileOptionsButton extends StatelessWidget {
  final IconData icon;
  final String data;
  final VoidCallback onPressed;

  const CustomProfileOptionsButton({
    super.key,
    required this.icon,
    required this.data,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.redAccent),
      title: Text(
        data,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onPressed,
    
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        
      ),

      tileColor: Colors.white,
      hoverColor: Colors.red[50],
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    );
  }
}
