import 'package:flutter/material.dart';

class HeroAppNavigation extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      destinations: [
        NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
        NavigationDestination(
          icon: Icon(Icons.shopping_bag_outlined),
          label: 'Shop',
        ),
        NavigationDestination(
          icon: Icon(Icons.favorite_outline),
          label: 'Saved',
        ),
        NavigationDestination(
          icon: Icon(Icons.shopping_cart_outlined),
          label: 'Cart',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          label: 'Account',
        ),
      ],
    );
  }
}
