import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class MenuBubble extends StatelessWidget {
  final void Function(String)? onSelected;

  const MenuBubble({super.key, this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kMenuBubbleColor,
        shape: BoxShape.circle,
      ),
      padding: const EdgeInsets.all(8),
      child: PopupMenuButton<String>(
        onSelected: onSelected,
        icon: const Icon(Icons.more_vert, color: Colors.black),
        itemBuilder: (context) => [
          const PopupMenuItem(value: "settings", child: Text("Paramètres")),
          const PopupMenuItem(value: "help", child: Text("Aide")),
          const PopupMenuItem(value: "logout", child: Text("Déconnexion")),
        ],
      ),
    );
  }
}
