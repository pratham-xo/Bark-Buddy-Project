// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class CircularCheckbox extends StatelessWidget {
   CircularCheckbox({
    super.key,
    required this.onTap,
    required this.selected
  });
  final VoidCallback onTap;
  bool selected = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.orange),
          color: selected ? Colors.orange : Colors.transparent,
        ),
      ),
    );
  }
}
