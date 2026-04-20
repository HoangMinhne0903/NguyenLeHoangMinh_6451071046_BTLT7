import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../utils/helper.dart';

class UserDetailScreen extends StatelessWidget {
  final User user;

  const UserDetailScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final avatarColor = Color(AppHelper.getAvatarColor(user.id));
    final initials = AppHelper.getInitials(user.name);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết liên hệ'),
        leading: const BackButton(),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            const SizedBox(height: 10),

            const Text(
              'MSSV: 6451071046',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const Text(
              'Tên: Nguyễn Lê Hoàng Minh',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 10),
            // Header avatar
            Container(
              width: double.infinity,
              color: const Color(0xFF1976D2),
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 42,
                    backgroundColor: avatarColor,
                    child: Text(
                      initials,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    user.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    user.company.name,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Thông tin chi tiết
            _buildSection(
              title: 'Thông tin liên hệ',
              items: [
                _InfoRow(icon: Icons.email_outlined, label: 'Email', value: user.email),
                _InfoRow(icon: Icons.phone_outlined, label: 'Điện thoại', value: user.phone),
                _InfoRow(icon: Icons.language_outlined, label: 'Website', value: user.website),
              ],
            ),
            _buildSection(
              title: 'Địa chỉ',
              items: [
                _InfoRow(
                  icon: Icons.location_on_outlined,
                  label: 'Địa chỉ',
                  value: user.address.fullAddress,
                ),
              ],
            ),
            _buildSection(
              title: 'Công ty',
              items: [
                _InfoRow(icon: Icons.business_outlined, label: 'Tên công ty', value: user.company.name),
                _InfoRow(icon: Icons.format_quote_outlined, label: 'Slogan', value: user.company.catchPhrase),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required List<Widget> items}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Card(
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: Color(0xFF1976D2),
                  letterSpacing: 0.5,
                ),
              ),
              const Divider(height: 16),
              ...items,
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Colors.blueGrey),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
              const SizedBox(height: 2),
              Text(value, style: const TextStyle(fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }
}