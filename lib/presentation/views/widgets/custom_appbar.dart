import 'package:daawat_kart/core/theme/font/m_font_style.dart';
import 'package:flutter/material.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        children: [
          //location icon
          const Icon(Icons.location_on_outlined),
          const SizedBox(width: 4),
           Text('Pratap Vihar Ghazaibad 201009', style: mTextStyle16(),),
          const Icon(Icons.keyboard_arrow_down_outlined),
        ],
      ),
      actions: [
        CircleAvatar(
          backgroundColor: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: const Icon(Icons.person_outline, color: Colors.blue),
            ),
          ),
        ),
      ],
    );
  }
}
