import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/profile_provider.dart';

class EditProfilePage extends ConsumerStatefulWidget {
  const EditProfilePage({super.key});

  @override
  ConsumerState<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends ConsumerState<EditProfilePage> {
  late final TextEditingController _name;
  late final TextEditingController _surname;
  late final TextEditingController _phone;
  late final TextEditingController _email;
  bool _isSaving = false;
  bool _initialized = false;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(profileProvider);
    final isKazakh = ref.watch(localeProvider).languageCode == 'kk';

    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (user.isGuest) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final go = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(isKazakh ? 'Тіркелу керек' : 'Требуется регистрация'),
            content: Text(isKazakh
                ? 'Профильді өңдеу үшін тіркелу қажет'
                : 'Для редактирования профиля требуется регистрация'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(isKazakh ? 'Болдырмау' : 'Отмена'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: Text(isKazakh ? 'Тіркелу' : 'Регистрация'),
              ),
            ],
          ),
        );
        if (context.mounted) {
          if (go == true) {
            context.push('/register');
          } else {
            context.pop();
          }
        }
      });
    }

    if (!_initialized) {
      _name = TextEditingController(text: user.name);
      _surname = TextEditingController(text: user.surname);
      _phone = TextEditingController(text: user.phone ?? '');
      _email = TextEditingController(text: user.email ?? '');
      _initialized = true;
    }

    return Scaffold(
      appBar: AppBar(title: Text(isKazakh ? 'Профильді өңдеу' : 'Редактировать профиль')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor:
                    Theme.of(context).colorScheme.primary.withOpacity(0.15),
                child: const Icon(Icons.person_rounded, size: 40),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(label: isKazakh ? 'Аты' : 'Имя', controller: _name),
              const SizedBox(height: AppSpacing.md),
              AppTextField(label: isKazakh ? 'Тегі' : 'Фамилия', controller: _surname),
              const SizedBox(height: AppSpacing.md),
              AppTextField(label: isKazakh ? 'Телефон' : 'Телефон', controller: _phone),
              const SizedBox(height: AppSpacing.md),
              AppTextField(label: 'Email', controller: _email),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: isKazakh ? 'Сақтау' : 'Сохранить',
                isLoading: _isSaving,
                onPressed: () async {
                  setState(() => _isSaving = true);
                  final updated = user.copyWith(
                    name: _name.text.trim(),
                    surname: _surname.text.trim(),
                    phone: _phone.text.trim(),
                    email: _email.text.trim(),
                  );
                  await ref.read(authRepositoryProvider).updateProfile(updated);
                  await ref.read(authProvider.notifier).refresh();
                  setState(() => _isSaving = false);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(isKazakh ? 'Сақталды' : 'Сохранено')),
                    );
                    context.pop();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}