import 'package:estore_mobile/core/widgets/section_header.dart';
import 'package:estore_mobile/features/home/models/Category.dart';
import 'package:estore_mobile/features/home/widgets/hero_app_bar.dart';
import 'package:estore_mobile/features/home/widgets/hero_app_navigation.dart';
import 'package:estore_mobile/features/home/widgets/hero_banner.dart';
import 'package:estore_mobile/features/home/widgets/search_hero.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colorScheme = theme.colorScheme;

    final List<Category> categories = Category.getCategories();

    return Scaffold(
      appBar: HeroAppBar(textTheme: textTheme, colorScheme: colorScheme),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: SingleChildScrollView(
          child: Column(
            spacing: 24,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // top search
              SearchHero(),

              // hero banner
              HeroBanner(colorScheme: colorScheme, textTheme: textTheme),

              // categories list
              buildCategorySection(textTheme, categories),

              Column(
                children: [
                  SectionHeader(
                    textTheme: textTheme,
                    title: 'Trending products',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: HeroAppNavigation(),
    );
  }

  Column buildCategorySection(TextTheme textTheme, List<Category> categories) {
    return Column(
      children: [
        SectionHeader(title: 'Shop By Category', textTheme: textTheme),
        SizedBox(height: 12),
        SizedBox(
          height: 28,
          child: ListView.builder(
            itemCount: categories.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (cotext, i) {
              return Padding(
                padding: EdgeInsets.only(left: 12),
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text(categories[i].name, style: textTheme.labelLarge),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}