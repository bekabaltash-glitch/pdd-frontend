import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_button.dart';
import '../providers/phone_auth_provider.dart';
import '../widgets/phone_field.dart';

class PhoneLoginPage extends ConsumerStatefulWidget {
  final bool isRegister;

  const PhoneLoginPage({super.key, this.isRegister = false});

  @override
  ConsumerState<PhoneLoginPage> createState() => _PhoneLoginPageState();
}

class _PhoneLoginPageState extends ConsumerState<PhoneLoginPage> {
  final _phoneController = TextEditingController();
  final _nameController = TextEditingController();
  final _codeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(phoneAuthProvider.notifier).start(isRegister: widget.isRegister);
    });
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _nameController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(phoneAuthProvider);
    final notifier = ref.read(phoneAuthProvider.notifier);
    final isRegister = state.isRegister;

    return Scaffold(
      appBar: AppBar(
        title: Text(isRegister ? 'Тіркелу' : 'Кіру'),
        leading: state.step == PhoneAuthStep.enterCode
            ? IconButton(
                icon: const Icon(Icons.arrow_back_rounded),
                onPressed: notifier.backToPhoneStep,
              )
            : null,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppSpacing.lg),
              if (state.step == PhoneAuthStep.enterPhone) ...[
                Text(
                  isRegister ? 'Тіркелу үшін деректеріңізді енгізіңіз' : 'Телефон нөміріңізді енгізіңіз',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.lg),
                if (isRegister) ...[
                  TextFormField(
                    controller: _nameController,
                    onChanged: notifier.setName,
                    decoration: const InputDecoration(labelText: 'Аты'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                PhoneField(
                  controller: _phoneController,
                  onChanged: notifier.setPhone,
                ),
                if (state.error != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(state.error!,
                      style: TextStyle(color: Theme.of(context).colorScheme.error)),
                ],
                const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: 'SMS код жіберу',
                  isLoading: state.isLoading,
                  onPressed: (state.phone.length >= 10 &&
                          (!isRegister || state.name.trim().isNotEmpty))
                      ? notifier.requestCode
                      : null,
                ),
              ] else ...[
                Text(
                  '${state.phone} нөміріне жіберілген кодты енгізіңіз',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.lg),
                TextFormField(
                  controller: _codeController,
                  keyboardType: TextInputType.number,
                  maxLength: 4,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 28, letterSpacing: 12),
                  decoration: const InputDecoration(counterText: ''),
                ),
                if (state.error != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(state.error!,
                      style: TextStyle(color: Theme.of(context).colorScheme.error)),
                ],
                const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: 'Растау',
                  isLoading: state.isLoading,
                  onPressed: _codeController.text.length == 4
                      ? () async {
                          final ok = await notifier.verifyCode(_codeController.text);
                          if (ok && context.mounted) context.go('/home');
                        }
                      : null,
                ),
                const SizedBox(height: AppSpacing.sm),
                TextButton(
                  onPressed: notifier.requestCode,
                  child: const Text('Кодты қайта жіберу'),
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              if (state.step == PhoneAuthStep.enterPhone)
                TextButton(
                  onPressed: () => context.pushReplacement(isRegister ? '/login' : '/register'),
                  child: Text(isRegister
                      ? 'Аккаунтыңыз бар ма? Кіру'
                      : 'Аккаунтыңыз жоқ па? Тіркелу'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
