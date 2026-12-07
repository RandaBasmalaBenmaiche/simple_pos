import 'package:flutter/material.dart';

/// Red "cancelled" label shown on voided invoices.
class VoidedChip extends StatelessWidget {
  const VoidedChip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.red),
      ),
      child: const Text(
        'ملغاة',
        style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }
}
