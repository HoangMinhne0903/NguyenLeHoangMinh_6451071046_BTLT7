import 'package:flutter/material.dart';
import '../models/user_model.dart';

class UpdatedInfoCard extends StatelessWidget {
  final UserModel user;

  const UpdatedInfoCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.teal.shade300, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.verified, color: Colors.teal, size: 20),
              const SizedBox(width: 8),
              Text(
                'Dữ liệu mới sau khi update',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.teal.shade800,
                ),
              ),
            ],
          ),
          const Divider(height: 20),
          _infoRow(Icons.badge, 'ID', user.id ?? '-'),
          _infoRow(Icons.person, 'Tên', user.name),
          _infoRow(Icons.email, 'Email', user.email),
          _infoRow(Icons.phone, 'Phone', user.phone),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.teal.shade600),
          const SizedBox(width: 8),
          Text('$label: ',
              style: const TextStyle(
                  fontWeight: FontWeight.w600, color: Colors.black54)),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Colors.black87),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}