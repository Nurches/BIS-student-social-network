import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_config.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_theme.dart';
import '../../../l10n/l10n.dart';
import '../../profile/presentation/language_picker.dart';
import '../data/mock_auth_repository.dart';
import '../domain/login_result.dart';
import '../domain/student.dart';
import 'session_controller.dart';
import 'sign_up_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  bool _submitting = false;
  bool _passwordVisible = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_submitting || !_formKey.currentState!.validate()) return;
    setState(() {
      _submitting = true;
      _error = null;
    });

    final t = context.l10n;
    String? error;
    try {
      final result = await ref
          .read(sessionControllerProvider.notifier)
          .login(email: _email.text, password: _password.text);
      error = loginErrorMessage(result, t);
    } on NetworkException {
      error = t.errNoConnection;
    } on ApiException {
      error = t.errServerRetry;
    }

    // On success the app root replaces this screen.
    if (!mounted) return;
    setState(() {
      _submitting = false;
      _error = error;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = context.l10n;
    final useMockApi = ref.watch(appConfigProvider).useMockApi;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            BrandHeader(subtitle: t.appTagline),
            Padding(
              padding: const EdgeInsets.all(16),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: AutofillGroup(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          t.loginWelcome,
                          style: theme.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(t.loginSubtitle, style: theme.textTheme.bodyLarge),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _email,
                          enabled: !_submitting,
                          keyboardType: TextInputType.emailAddress,
                          autofillHints: const [AutofillHints.email],
                          autocorrect: false,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            labelText: t.fieldUniversityEmail,
                            hintText: 'name@kbtu.kz',
                            border: const OutlineInputBorder(),
                          ),
                          validator: (value) =>
                              validateUniversityEmail(value, t),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _password,
                          enabled: !_submitting,
                          obscureText: !_passwordVisible,
                          autofillHints: const [AutofillHints.password],
                          textInputAction: TextInputAction.done,
                          onFieldSubmitted: (_) => _submit(),
                          decoration: InputDecoration(
                            labelText: t.fieldPassword,
                            border: const OutlineInputBorder(),
                            suffixIcon: IconButton(
                              tooltip: _passwordVisible
                                  ? t.hidePassword
                                  : t.showPassword,
                              icon: Icon(
                                _passwordVisible
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                              onPressed: () => setState(
                                () => _passwordVisible = !_passwordVisible,
                              ),
                            ),
                          ),
                          validator: (value) =>
                              (value ?? '').isEmpty ? t.enterPassword : null,
                        ),
                        if (_error case final error?) ...[
                          const SizedBox(height: 16),
                          _ErrorBanner(message: error),
                        ],
                        const SizedBox(height: 24),
                        FilledButton(
                          onPressed: _submitting ? null : _submit,
                          child: _submitting
                              ? const SizedBox.square(
                                  dimension: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 3,
                                  ),
                                )
                              : Text(t.signIn),
                        ),
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: _submitting
                              ? null
                              : () => Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => const SignUpScreen(),
                                  ),
                                ),
                          child: Text(t.goToSignUp),
                        ),
                        const Align(child: LanguageButton()),
                        if (useMockApi) ...[
                          const SizedBox(height: 16),
                          Text(
                            t.demoMode(
                              MockAuthRepository.students.first.email,
                              MockAuthRepository.demoPassword,
                            ),
                            style: theme.textTheme.bodyMedium,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The email field's check, on the login and the sign-up screens.
String? validateUniversityEmail(String? value, AppLocalizations t) {
  final email = (value ?? '').trim();
  if (email.isEmpty) return t.enterUniversityEmail;
  if (!isUniversityEmail(email)) return t.useUniversityEmail;
  return null;
}

/// Message shown under the form, or null when the login succeeded.
String? loginErrorMessage(LoginResult result, AppLocalizations t) =>
    switch (result) {
      LoginSucceeded() => null,
      LoginInvalidCredentials() => t.loginWrong,
      LoginNotUniversityEmail() => t.loginNotUniversity,
      LoginLocked(:final retryAfter) => t.loginLocked(
        t.tryAgainInMinutes(
          retryAfter == null
              ? 15
              : math.max(1, (retryAfter.inSeconds / 60).ceil()),
        ),
      ),
    };

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: colors.errorContainer,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.error_outline, color: colors.onErrorContainer),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: colors.onErrorContainer),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The blue header with the app icon, on the login and sign-up screens.
class BrandHeader extends StatelessWidget {
  const BrandHeader({required this.subtitle, super.key});

  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(24, top + 20, 24, 22),
      decoration: const BoxDecoration(
        gradient: AppTheme.brandGradient,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x40000000),
                  blurRadius: 16,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Image.asset(
                'assets/icon/qatys_logo.png',
                width: 64,
                height: 64,
                semanticLabel: 'Qatys',
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Qatys',
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70, fontSize: 15),
          ),
        ],
      ),
    );
  }
}
