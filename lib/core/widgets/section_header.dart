import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {

  final String title;
  final String brow;

  const new({
    super.key,
    required this.textTheme,
    required this.title,
    this.brow = 'View all'
  });

  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: textTheme.titleMedium,),
        TextButton(onPressed: () {}, child: Text(brow))
      ],
    );
  }
}