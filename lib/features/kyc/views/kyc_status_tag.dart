import 'package:flutter/material.dart';

Widget kycStatusTag(String status) {
  if (status.isEmpty) return const SizedBox();

  Color bg;
  Color fg;
  IconData icon;
  String text;

  switch (status) {
    case 'APPROVED':
      bg = Colors.green.shade100;
      fg = Colors.green.shade800;
      icon = Icons.check_circle;
      text = 'KYC Approved';
      break;

    case 'PENDING':
      bg = Colors.orange.shade100;
      fg = Colors.orange.shade800;
      icon = Icons.hourglass_top;
      text = 'KYC Pending Review';
      break;

    case 'REJECTED':
      bg = Colors.red.shade100;
      fg = Colors.red.shade800;
      icon = Icons.cancel;
      text = 'KYC Rejected';
      break;

    default:
      return const SizedBox();
  }

  return Container(
    margin: const EdgeInsets.all(16),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: fg.withOpacity(0.4)),
    ),
    child: Row(
      children: [
        Icon(icon, color: fg),
        const SizedBox(width: 10),
        Text(
          text,
          style: TextStyle(
            color: fg,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}
