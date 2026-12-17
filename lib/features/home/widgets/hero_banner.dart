import 'package:estore_mobile/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

class HeroBanner extends StatelessWidget {
  const new({
    super.key,
    required this.colorScheme,
    required this.textTheme,
  });

  final ColorScheme colorScheme;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: AppSpacing.radiusMd,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Discover. Shop. Upgrade.',
                style: textTheme.titleSmall?.copyWith(
                  color: colorScheme.primary,
                ),
              ),
              SizedBox(height: 12),
              Text('Latest Tech\nGadgets', style: textTheme.headlineMedium,),
              SizedBox(height: 24),
              FilledButton(onPressed: (){}, child: Text('Shop Now'))
            ],
          ),
          Spacer(),
          SizedBox(
            height: 150,
            child: Image.asset('assets/images/iPhone.png'),
          )
        ],
      ),
    );
  }
}
