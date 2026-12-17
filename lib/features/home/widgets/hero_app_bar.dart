import 'package:flutter/material.dart';

class HeroAppBar extends StatelessWidget implements PreferredSize{
  const new({
    super.key,
    required this.textTheme,
    required this.colorScheme,
  });

  final TextTheme textTheme;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        'eSt4re',
        style: textTheme.headlineMedium?.copyWith(color: colorScheme.primary),
      ),
      actions: [
        IconButton(onPressed: () {}, icon: Icon(Icons.favorite_outline)),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.shopping_cart_outlined),
        ),
      ],
    );
  }

  @override
  // TODO: implement child
  Widget get child => throw UnimplementedError();

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}