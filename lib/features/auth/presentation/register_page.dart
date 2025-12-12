import 'package:flutter/material.dart';
import 'package:spendless_app/design_system/themes/app_theme.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _usernameController = TextEditingController();

  late ColorScheme colors;
  late TextTheme textTheme;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    colors = Theme.of(context).colorScheme;
    textTheme = Theme.of(context).textTheme;
  }

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 60),
              WalletBox(colors),
              const SizedBox(height: 24),
              CustomHeadlineTexts(
                textTheme, colors 
              ),
              const SizedBox(height: 32),
              CustomUserNameInput(
                textTheme, colors, controller: _usernameController,
              ),
              const SizedBox(height: 16),
              CustomButton(
                textTheme, colors,
                title: "Next",
                canTap: false,
                onTap: () {

                },
                hasIcon: true,
              ),
              const SizedBox(height: 24),
              const _SignInLink(),
            ],
          ),
        ),
      ),
    );
  }
}



class WalletBox extends StatelessWidget {
  final ColorScheme colors;
  const WalletBox(this.colors, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64, height: 64,
      padding: EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Image.asset("assets/icons/wallet.png"),
    );
  }
}


class CustomHeadlineTexts extends StatelessWidget {
  final TextTheme textTheme;
  final ColorScheme colors;
  final bool isCenter;
  const CustomHeadlineTexts(this.textTheme, this.colors, {
    super.key, this.isCenter = true
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      alignment: isCenter ? Alignment.center : Alignment.centerLeft,
      width: double.infinity,
      child: Column(
        children: [
          Text(
            'Welcome to SpendLess! How can we address you?',
            style: textTheme.headlineMedium,
            textAlign: isCenter ? TextAlign.center : null,
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: Text(
              'Create unique username',
              style: textTheme.bodyMedium,
              textAlign: isCenter ? TextAlign.center : null,
            ),
          ),
        ],
      ),
    );
  }
}


class CustomUserNameInput extends StatelessWidget {
  final TextEditingController controller;
  final TextTheme textTheme;
  final ColorScheme colors;

  const CustomUserNameInput(
    this.textTheme, this.colors, 
    {super.key, required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.onSurface.withAlpha(10),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller,
        style: textTheme.displayMedium,
        textAlign: TextAlign.center,
        cursorHeight: 36,
        decoration: InputDecoration(
          hintText: 'username',
          hintStyle: textTheme.displayMedium!.copyWith(
            color: customOpacity(colors.onSurface, 38),
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}



// Next Button Widget
class CustomButton extends StatelessWidget {
  final TextTheme textTheme;
  final ColorScheme colors;
  final VoidCallback onTap;
  final String title;
  final bool hasIcon;
  final bool canTap;

  const CustomButton(
    this.textTheme, this.colors,
    {super.key, required this.onTap, this.canTap = true,
    this.hasIcon = false, required this.title}
  );

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: canTap ? colors.primary : customOpacity(colors.onSurface, 12),
          borderRadius: BorderRadius.circular(16)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: textTheme.titleMedium?.copyWith(
                color: canTap ? colors.onPrimary : customOpacity(colors.onSurface, 38),
              ),
            ),
            const SizedBox(width: 8),
            if(hasIcon)
            SizedBox(
              height: 18, width: 18,
              child: Image.asset(
                "assets/icons/arrow_forward.png", 
                color: canTap ? colors.onPrimary : customOpacity(colors.onSurface, 38),
              ),
            )
          ],
        ),
      ),
    );
  }
}



// Sign In Link Widget
class _SignInLink extends StatelessWidget {
  const _SignInLink();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return TextButton(
      onPressed: () {
        // Navigate to sign in
      },
      child: Text(
        'Already have an account?',
        style: textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}