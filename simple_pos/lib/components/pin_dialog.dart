import 'package:flutter/material.dart';

/// The Private Space PIN. Also guards owner-only actions such as cancelling
/// an invoice.
const String _privateSpacePin = '18071970';

/// Asks for the Private Space PIN. Returns true only if the correct PIN was
/// entered; false if it was cancelled.
Future<bool> showPinDialog(
  BuildContext context, {
  String title = 'أدخل كلمة مرور الفضاء الخاص',
  String confirmLabel = 'دخول',
}) async {
  final pinController = TextEditingController();

  void submit(BuildContext dialogContext) {
    if (pinController.text == _privateSpacePin) {
      Navigator.of(dialogContext).pop(true);
    } else {
      ScaffoldMessenger.of(dialogContext).showSnackBar(
        const SnackBar(content: Text('كلمة المرور غير صحيحة')),
      );
    }
  }

  final bool? isCorrect = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text(title, textAlign: TextAlign.center),
        content: TextField(
          controller: pinController,
          autofocus: true,
          obscureText: true,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          decoration: const InputDecoration(
            hintText: 'كلمة المرور',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (_) => submit(dialogContext),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () => submit(dialogContext),
            child: Text(confirmLabel),
          ),
        ],
      );
    },
  );

  pinController.dispose();
  return isCorrect == true;
}
