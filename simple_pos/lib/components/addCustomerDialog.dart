import 'package:flutter/material.dart';
import 'package:simple_pos/components/customer_card.dart';
import 'package:simple_pos/components/dispose_with.dart';
import 'package:flutter/services.dart';
import 'package:simple_pos/styles/my_colors.dart';
import 'package:simple_pos/services/local_database/model/tablecustomers.dart';

/// Asks for a new client's details. [onAdd] inserts the client and returns
/// its id; with [showCardAfterCreate], its barcode card is shown next.
Future<void> showAddCustomerDialog(
  BuildContext context,
  Future<int?> Function(String name, String phone, String debt) onAdd,
  {bool showCardAfterCreate = false}) {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController debtController = TextEditingController(text: "0");

  // Focus nodes to handle Enter key navigation
  final FocusNode nameFocus = FocusNode();
  final FocusNode phoneFocus = FocusNode();
  final FocusNode debtFocus = FocusNode();

  void cleanup() {
    nameController.dispose();
    phoneController.dispose();
    debtController.dispose();
    nameFocus.dispose();
    phoneFocus.dispose();
    debtFocus.dispose();
  }

  var submitting = false;
  Future<void> submit(BuildContext dialogContext) async {
    if (submitting) return; // a second Enter must not create a second client
    if (nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(dialogContext).showSnackBar(
        const SnackBar(content: Text("الرجاء إدخال اسم العميل")),
      );
      return;
    }
    submitting = true;
    final id = await onAdd(
      nameController.text,
      phoneController.text,
      debtController.text,
    );
    submitting = false;
    if (!dialogContext.mounted) return;
    if (id == null) {
      ScaffoldMessenger.of(dialogContext).showSnackBar(
        const SnackBar(content: Text("تعذر إضافة العميل")),
      );
      return;
    }
    Navigator.pop(dialogContext);
    if (!showCardAfterCreate) return;
    final customer = await DCustomersTable().getCustomerById(id);
    if (customer != null && context.mounted) {
      await showCustomerCardDialog(context, customer, created: true);
    }
  }

  return showDialog(
    context: context,
    builder: (context) {
      // cleanup runs once the dialog has fully closed.
      return DisposeWith(onDispose: cleanup, child: Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildTextField(
                label: "اسم العميل",
                controller: nameController,
                context: context,
                focusNode: nameFocus,
                autofocus: true,
                onSubmitted: (_) => FocusScope.of(context).requestFocus(phoneFocus),
              ),
              const SizedBox(height: 10),
              _buildTextField(
                label: "الهاتف",
                controller: phoneController,
                keyboardType: TextInputType.phone,
                context: context,
                focusNode: phoneFocus,
                onSubmitted: (_) => FocusScope.of(context).requestFocus(debtFocus),
              ),
              const SizedBox(height: 10),
              _buildTextField(
                label: "الديْن",
                controller: debtController,
                keyboardType: TextInputType.number,
                numbersOnly: true,
                context: context,
                focusNode: debtFocus,
                onSubmitted: (_) => submit(context),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text("إلغاء", style: TextStyle(fontSize: 20, color: Colors.white)),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: MyColors.mainColor(context),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => submit(context),
                    child: const Text("إضافة", style: TextStyle(fontSize: 20, color: Colors.white)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ));
    },
  );
}

Widget _buildTextField({
  required String label,
  required TextEditingController controller,
  TextInputType keyboardType = TextInputType.text,
  bool numbersOnly = false,
  BuildContext? context,
  FocusNode? focusNode,
  bool autofocus = false,
  void Function(String)? onSubmitted,
}) {
  return TextField(
    controller: controller,
    keyboardType: keyboardType,
    inputFormatters: numbersOnly ? [FilteringTextInputFormatter.digitsOnly] : null,
    focusNode: focusNode,
    autofocus: autofocus,
    onSubmitted: onSubmitted,
    decoration: InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      filled: true,
      fillColor: context != null ? MyColors.secondColor(context) : Colors.grey[200],
    ),
  );
}
