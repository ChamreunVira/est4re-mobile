import 'package:estore_mobile/core/widgets/app_text_field.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _emailController = TextEditingController();

  void _handleSubmit() {
    String inputValue = _emailController.text;
    print('User entered: $inputValue');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(textTheme),

              SizedBox(height: 56),

              _buildAuthTitle(textTheme),

              SizedBox(height: 48),

              _buildAuthForm(_emailController, textTheme),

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
        Text('Sign up continue shopping.', style: textTheme.bodyLarge),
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
          child: Text('Login'),
        ),
        TextButton(onPressed: () {}, child: Text('Continue as guest')),
      ],
    );
  }

  Column _buildAuthForm(TextEditingController controller, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          label: 'Username',
          hintText: 'Chamreun Vira',
          controller: controller,
        ),
        SizedBox(height: 24),

        AppTextField(
          label: 'Email address',
          hintText: 'virachamreun@gmail.com',
          controller: controller,
        ),
        SizedBox(height: 24),

        AppTextField(
          label: 'Password',
          hintText: 'Enter your password',
          controller: controller,
        ),
        SizedBox(height: 12),

        Text(
          'Forgot password?',
          textAlign: .right,
          style: textTheme.labelMedium,
        ),
        SizedBox(height: 32),
        FilledButton(onPressed: _handleSubmit, child: Text('Sign up')),
      ],
    );
  }

  Row _buildHeader(TextTheme textTheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.chevron_left),
        ),
        Text('Sign up', style: textTheme.titleMedium),
        SizedBox(),
      ],
    );
  }
}
