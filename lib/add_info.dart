import 'package:flutter/material.dart';

class add_info extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const add_info({
    super.key,
    required this.icon,
    required this.label,
    required this.value,

  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          children: [
            Icon(icon,size: 32,),
            SizedBox(height: 8,),
            Text(label),
            SizedBox(height: 8,),
            Text(value,style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),
            ),
          ],
        )
      ],
    );
  }
}