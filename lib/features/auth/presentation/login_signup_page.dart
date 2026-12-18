import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import 'auth_controller.dart';

class LoginSignupPage extends ConsumerStatefulWidget {
  const LoginSignupPage({super.key});

  @override
  ConsumerState<LoginSignupPage> createState() => _LoginSignupPageState();
}

class _LoginSignupPageState extends ConsumerState<LoginSignupPage> {
  bool _isLoginMode = true;
  bool _obscurePassword = true;

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _switchMode(bool isLogin) {
    setState(() {
      _isLoginMode = isLogin;
    });
    ref.read(authControllerProvider.notifier).clearError();
  }

  void _submit() {
    final notifier = ref.read(authControllerProvider.notifier);
    if (_isLoginMode) {
      notifier.login(
        email: _emailController.text,
        password: _passwordController.text,
      );
    } else {
      notifier.signUp(
        name: _nameController.text,
        email: _emailController.text,
        password: _passwordController.text,
        confirmPassword: _confirmPasswordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: ClipRRect(
  borderRadius: BorderRadius.circular(14),
  child: SvgPicture.asset(
    'assets/images/muse_logo.svg',
    width: 56,
    height: 56,
    fit: BoxFit.cover,
  ),
),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          AppStrings.appName,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: AppColors.charcoal,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          AppStrings.signInSubtitle,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.charcoalMuted,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _buildModeToggle(),
                        const SizedBox(height: 20),
                        if (!_isLoginMode) ...[
                          const _FieldLabel(AppStrings.nameLabel),
                          const SizedBox(height: 6),
                          TextField(
                            controller: _nameController,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              hintText: AppStrings.nameHint,
                            ),
                          ),
                          const SizedBox(height: 14),
                        ],
                        const _FieldLabel(AppStrings.emailLabel),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            hintText: AppStrings.emailHint,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const _FieldLabel(AppStrings.passwordLabel),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          textInputAction: _isLoginMode
                              ? TextInputAction.done
                              : TextInputAction.next,
                          onSubmitted: (_) {
                            if (_isLoginMode) _submit();
                          },
                          decoration: InputDecoration(
                            hintText: AppStrings.passwordHint,
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                        if (!_isLoginMode) ...[
                          const SizedBox(height: 14),
                          const _FieldLabel(AppStrings.confirmPasswordLabel),
                          const SizedBox(height: 6),
                          TextField(
                            controller: _confirmPasswordController,
                            obscureText: _obscurePassword,
                            textInputAction: TextInputAction.done,
                            onSubmitted: (_) => _submit(),
                            decoration: const InputDecoration(
                              hintText: AppStrings.confirmPasswordHint,
                            ),
                          ),
                        ],
                        if (authState.errorMessage != null) ...[
                          const SizedBox(height: 14),
                          Text(
                            authState.errorMessage!,
                            style: const TextStyle(
                              color: AppColors.error,
                              fontSize: 13,
                            ),
                          ),
                        ],
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: authState.isLoading ? null : _submit,
                          child: authState.isLoading
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.onDark,
                                  ),
                                )
                              : Text(
                                  _isLoginMode
                                      ? AppStrings.loginButton
                                      : AppStrings.createAccountButton,
                                ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _isLoginMode
                                  ? AppStrings.noAccountPrompt
                                  : AppStrings.haveAccountPrompt,
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.charcoalMuted,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _switchMode(!_isLoginMode),
                              child: Text(
                                _isLoginMode
                                    ? AppStrings.signupTab
                                    : AppStrings.loginTab,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primaryTerracotta,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.lock_outline,
                      size: 16,
                      color: AppColors.charcoalMuted,
                    ),
                    SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        AppStrings.localOnlyNote,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.charcoalMuted,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModeToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.sidebar,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ToggleSegment(
              label: AppStrings.loginTab,
              selected: _isLoginMode,
              onTap: () => _switchMode(true),
            ),
          ),
          Expanded(
            child: _ToggleSegment(
              label: AppStrings.signupTab,
              selected: !_isLoginMode,
              onTap: () => _switchMode(false),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToggleSegment extends StatelessWidget {
  const _ToggleSegment({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.inputFill : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: selected
              ? Border.all(color: AppColors.primaryTerracotta, width: 1)
              : null,
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected ? AppColors.charcoal : AppColors.charcoalMuted,
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.charcoal,
      ),
    );
  }
}
