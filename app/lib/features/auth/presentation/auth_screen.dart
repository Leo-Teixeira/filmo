import 'package:filmo/core/dto/form_dto.dart';
import 'package:filmo/core/widgets/button_widget.dart';
import 'package:filmo/core/layout/container_screen.dart';
import 'package:filmo/core/widgets/form_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/auth_exception.dart';
import 'auth_controller.dart';
import 'auth_validators.dart';

enum AuthMode { login, register }

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _displayName = TextEditingController();

  AuthMode _mode = AuthMode.login;
  bool _submitting = false;
  bool _obscure = true;
  String? _error;

  bool get _isRegister => _mode == AuthMode.register;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _displayName.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    final controller = ref.read(authControllerProvider.notifier);
    try {
      if (_isRegister) {
        await controller.register(
          email: _email.text.trim(),
          password: _password.text,
          displayName: _displayName.text.trim(),
        );
      } else {
        await controller.login(
          email: _email.text.trim(),
          password: _password.text,
        );
      }
    } on AuthException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ContainerScreen(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 16,
              children: [
                Icon(
                  Icons.movie_filter_rounded,
                  size: 56,
                  color: theme.colorScheme.primary,
                ),
                Text(
                  'Filmo',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Ta filmographie, partagée avec ton foyer.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                SegmentedButton<AuthMode>(
                  segments: const [
                    ButtonSegment(
                      value: AuthMode.login,
                      label: Text('Connexion'),
                    ),
                    ButtonSegment(
                      value: AuthMode.register,
                      label: Text('Inscription'),
                    ),
                  ],
                  selected: {_mode},
                  onSelectionChanged: _submitting
                      ? null
                      : (selection) => setState(() {
                          _mode = selection.first;
                          _error = null;
                        }),
                ),
                if (_isRegister)
                  FormWidget(
                    dto: FormDto(
                      controller: _displayName,
                      type: TextInputType.text,
                      labelText: 'Pseudo',
                      prefixIcon: Icons.person_outline,
                      action: TextInputAction.next,
                      validator: AuthValidators.displayName,
                    ),
                  ),
                FormWidget(
                  dto: FormDto(
                    controller: _email,
                    labelText: 'Email',
                    prefixIcon: Icons.alternate_email,
                    type: TextInputType.emailAddress,
                    autofillHints: AutofillHints.email,
                    action: TextInputAction.next,
                    validator: AuthValidators.email,
                  ),
                ),
                FormWidget(
                  dto: FormDto(
                    controller: _password,
                    type: TextInputType.visiblePassword,
                    labelText: 'Mot de passe',
                    prefixIcon: Icons.lock_outline,
                    suffixIcon: IconButton(
                      tooltip: _obscure ? 'Afficher' : 'Masquer',
                      icon: Icon(
                        _obscure ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () => setState(() => _obscure = !_obscure),
                    ),
                    obscureText: _obscure,
                    autofillHints: _isRegister
                        ? AutofillHints.newPassword
                        : AutofillHints.password,

                    onFieldSubmitted: (_) => _submit(),
                    validator: _isRegister
                        ? AuthValidators.newPassword
                        : AuthValidators.required,
                  ),
                ),
                if (_error != null)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.errorContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _error!,
                      style: TextStyle(
                        color: theme.colorScheme.onErrorContainer,
                      ),
                    ),
                  ),
                ButtonWidget(
                  onPressed: () => _submitting ? null : _submit,
                  color: Colors.limeAccent,
                  child: _submitting
                      ? const SizedBox.square(
                          dimension: 22,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(_isRegister ? 'Créer mon compte' : 'Se connecter'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
