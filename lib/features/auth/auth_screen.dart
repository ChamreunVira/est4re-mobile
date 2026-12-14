import 'package:estore_mobile/core/widgets/app_text_field.dart';
import 'package:flutter/material.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colorScheme = theme.colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(textTheme),

              SizedBox(height: 64),

              _buildAuthTitle(textTheme),

              SizedBox(height: 48),

              _buildAuthForm(textTheme),

              SizedBox(height: 24),

              Divider(),

              SizedBox(height: 24),

              _buildAuthAction(),
            ],
          ),
        ),
      ),
    );
  }

  Column _buildAuthTitle(TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Welcome back', style: textTheme.headlineMedium),
        SizedBox(height: 8),
        Text('Sign in continue shopping.', style: textTheme.bodyLarge),
      ],
    );
  }

  Column _buildAuthAction() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 18,
      children: [
        Text('New to store', textAlign: .center),
        OutlinedButton(
          onPressed: () {},
          style: ButtonStyle(
            foregroundColor: const WidgetStatePropertyAll<Color>(Colors.black),
          ),
          child: Text('Create account'),
        ),
        TextButton(onPressed: () {}, child: Text('Continue as guest')),
      ],
    );
  }

  Column _buildAuthForm(TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          label: 'Email address',
          hintText: 'virachamreun@gmail.com',
        ),
        SizedBox(height: 24),
        AppTextField(label: 'Password', hintText: 'Enter your password'),
        SizedBox(height: 12),
        Text(
          'Forgot password?',
          textAlign: .right,
          style: textTheme.labelMedium,
        ),
        SizedBox(height: 32),
        FilledButton(onPressed: () {}, child: Text('Sign in')),
      ],
    );
  }

  Row _buildHeader(TextTheme textTheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Ink(child: Icon(Icons.chevron_left)),
        Text('Sign in', style: textTheme.titleMedium),
        SizedBox(),
      ],
    );
  }
}
