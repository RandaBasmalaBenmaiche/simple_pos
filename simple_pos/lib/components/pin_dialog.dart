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
  final bool? isCorrect = await showDialog<bool>(
    context: context,
    builder: (_) => _PinDialog(title: title, confirmLabel: confirmLabel),
  );
  return isCorrect == true;
}

/// Owns its text controller so the controller is disposed only once the
/// dialog has finished closing. (Disposing it right after `showDialog`
/// returned broke the closing animation, which still uses the text field.)
class _PinDialog extends StatefulWidget {
  const _PinDialog({required this.title, required this.confirmLabel});

  final String title;
  final String confirmLabel;

  @override
  State<_PinDialog> createState() => _PinDialogState();
}

class _PinDialogState extends State<_PinDialog> {
  final TextEditingController _pinController = TextEditingController();

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_pinController.text == _privateSpacePin) {
      Navigator.of(context).pop(true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('كلمة المرور غير صحيحة')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: Text(widget.title, textAlign: TextAlign.center),
      content: TextField(
        controller: _pinController,
        autofocus: true,
        obscureText: true,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.done,
        decoration: const InputDecoration(
          hintText: 'كلمة المرور',
          border: OutlineInputBorder(),
        ),
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('إلغاء'),
        ),
        ElevatedButton(
          onPressed: _submit,
          child: Text(widget.confirmLabel),
        ),
      ],
    );
  }
}
