import 'package:flutter/material.dart';
import '../../../../core/theme/app_radius.dart';

class WhatsAppPayButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isLoading;

  const WhatsAppPayButton({super.key, this.onPressed, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: FilledButton.icon(
        onPressed: isLoading ? null : onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF25D366),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
        ),
        icon: isLoading
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
              )
            : const Icon(Icons.chat_rounded),
        label: const Text('WhatsApp арқылы төлеу'),
      ),
    );
  }
}
