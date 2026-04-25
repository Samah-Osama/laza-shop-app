import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laza_shop_app/blocs/local_cubit.dart';
import 'package:laza_shop_app/blocs/theme/theme_cubit.dart';
import 'package:laza_shop_app/blocs/theme/theme_state.dart';
import 'package:laza_shop_app/l10n/app_localizations.dart';
import 'package:laza_shop_app/screens/home_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSubmit(AppLocalizations l10n) {
    if (_formKey.currentState?.validate() ?? false) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => SuccessDialog(
          title: l10n.accountCreatedTitle,
          message: l10n.accountCreatedMessage,
          buttonText: l10n.okButton,
          onDismissed: _navigateToHome,
        ),
      );
    }
  }

  void _navigateToHome() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => const HomeScreen(),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, _) => Scaffold(
        appBar: SignUpAppBar(l10n: l10n!),
        body: SafeArea(
          child: SignUpBody(
            formKey: _formKey,
            fullNameController: _fullNameController,
            emailController: _emailController,
            passwordController: _passwordController,
            confirmPasswordController: _confirmPasswordController,
            obscurePassword: _obscurePassword,
            obscureConfirmPassword: _obscureConfirmPassword,
            onTogglePassword: () =>
                setState(() => _obscurePassword = !_obscurePassword),
            onToggleConfirmPassword: () => setState(
                () => _obscureConfirmPassword = !_obscureConfirmPassword),
            onSubmit: () => _onSubmit(l10n),
            l10n: l10n,
          ),
        ),
      ),
    );
  }
}


class SignUpAppBar extends StatelessWidget implements PreferredSizeWidget {
  final AppLocalizations l10n;

  const SignUpAppBar({super.key, required this.l10n});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(l10n.appTitle),
      actions: [
        ThemeToggleButton(tooltip: l10n.toggleThemeTooltip),
        LanguageToggleButton(label: l10n.toggleLanguage),
        const SizedBox(width: 4),
      ],
    );
  }
}


class ThemeToggleButton extends StatelessWidget {
  final String tooltip;

  const ThemeToggleButton({super.key, required this.tooltip});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeCubit>().state.isDark;
    return IconButton(
      icon: Icon(isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
      tooltip: tooltip,
      onPressed: () => context.read<ThemeCubit>().toggleTheme(),
    );
  }
}


class LanguageToggleButton extends StatelessWidget {
  final String label;

  const LanguageToggleButton({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => context.read<LocaleCubit>().toggleLocale(),
      child: Text(label,
          style:
              TextStyle(color: Theme.of(context).colorScheme.primary)),
    );
  }
}


class SignUpBody extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController fullNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final VoidCallback onTogglePassword;
  final VoidCallback onToggleConfirmPassword;
  final VoidCallback onSubmit;
  final AppLocalizations l10n;

  const SignUpBody({
    super.key,
    required this.formKey,
    required this.fullNameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.obscurePassword,
    required this.obscureConfirmPassword,
    required this.onTogglePassword,
    required this.onToggleConfirmPassword,
    required this.onSubmit,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          SignUpHeader(l10n: l10n),
          const SizedBox(height: 32),
          SignUpForm(
            formKey: formKey,
            fullNameController: fullNameController,
            emailController: emailController,
            passwordController: passwordController,
            confirmPasswordController: confirmPasswordController,
            obscurePassword: obscurePassword,
            obscureConfirmPassword: obscureConfirmPassword,
            onTogglePassword: onTogglePassword,
            onToggleConfirmPassword: onToggleConfirmPassword,
            onSubmit: onSubmit,
            l10n: l10n,
          ),
        ],
      ),
    );
  }
}


class SignUpHeader extends StatelessWidget {
  final AppLocalizations l10n;

  const SignUpHeader({super.key, required this.l10n});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.signUpTitle,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          l10n.signUpSubtitle,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

// ─── Sign Up Form ─────────────────────────────────────────────────────────────

class SignUpForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController fullNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final bool obscurePassword;
  final bool obscureConfirmPassword;
  final VoidCallback onTogglePassword;
  final VoidCallback onToggleConfirmPassword;
  final VoidCallback onSubmit;
  final AppLocalizations l10n;

  const SignUpForm({
    super.key,
    required this.formKey,
    required this.fullNameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.obscurePassword,
    required this.obscureConfirmPassword,
    required this.onTogglePassword,
    required this.onToggleConfirmPassword,
    required this.onSubmit,
    required this.l10n,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          SignUpTextField(
            controller: fullNameController,
            label: l10n.fullNameLabel,
            hint: l10n.fullNameHint,
            icon: Icons.person_outline_rounded,
            validator: (v) {
              if (v == null || v.trim().isEmpty) return l10n.fullNameRequiredError;
              if (v.trim()[0] != v.trim()[0].toUpperCase() ||
                  v.trim()[0] == v.trim()[0].toLowerCase()) {
                return l10n.fullNameCapitalError;
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          SignUpTextField(
            controller: emailController,
            label: l10n.emailLabel,
            hint: l10n.emailHint,
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            validator: (v) {
              if (v == null || v.trim().isEmpty) return l10n.emailRequiredError;
              if (!v.contains('@')) return l10n.emailInvalidError;
              return null;
            },
          ),
          const SizedBox(height: 16),
          PasswordTextField(
            controller: passwordController,
            label: l10n.passwordLabel,
            hint: l10n.passwordHint,
            obscure: obscurePassword,
            onToggle: onTogglePassword,
            validator: (v) {
              if (v == null || v.isEmpty) return l10n.passwordRequiredError;
              if (v.length < 6) return l10n.passwordLengthError;
              return null;
            },
          ),
          const SizedBox(height: 16),
          PasswordTextField(
            controller: confirmPasswordController,
            label: l10n.confirmPasswordLabel,
            hint: l10n.confirmPasswordHint,
            obscure: obscureConfirmPassword,
            onToggle: onToggleConfirmPassword,
            validator: (v) {
              if (v == null || v.isEmpty) return l10n.confirmPasswordRequiredError;
              if (v != passwordController.text) {
                return l10n.confirmPasswordMismatchError;
              }
              return null;
            },
          ),
          const SizedBox(height: 32),
          CreateAccountButton(onPressed: onSubmit, label: l10n.createAccountButton),
        ],
      ),
    );
  }
}


class SignUpTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final TextInputType keyboardType;
  final String? Function(String?) validator;

  const SignUpTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.keyboardType = TextInputType.text,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(0.4),
      ),
    );
  }
}


class PasswordTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final bool obscure;
  final VoidCallback onToggle;
  final String? Function(String?) validator;

  const PasswordTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.obscure,
    required this.onToggle,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: const Icon(Icons.lock_outline_rounded),
        suffixIcon: IconButton(
          icon: Icon(obscure
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined),
          onPressed: onToggle,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceContainer,
      ),
    );
  }
}


class CreateAccountButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;

  const CreateAccountButton({
    super.key,
    required this.onPressed,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}


class SuccessDialog extends StatelessWidget {
  final String title;
  final String message;
  final String buttonText;
  final VoidCallback onDismissed;

  const SuccessDialog({
    super.key,
    required this.title,
    required this.message,
    required this.buttonText,
    required this.onDismissed,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Row(
        children: [
          Icon(Icons.check_circle_rounded,
              color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 8),
          Text(title),
        ],
      ),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
            onDismissed();
          },
          child: Text(buttonText),
        ),
      ],
    );
  }
}