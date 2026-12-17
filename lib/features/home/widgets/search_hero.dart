import 'package:flutter/material.dart';

class SearchHero extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
          prefixIcon: Icon(Icons.search_outlined),
          hintText: 'Search products and ideas'
      ),
    );
  }
}
