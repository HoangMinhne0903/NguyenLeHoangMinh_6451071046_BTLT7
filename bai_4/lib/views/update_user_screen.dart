import 'package:flutter/material.dart';
import '../controller/user_controller.dart';
import '../models/user_model.dart';
import '../utils/app_constants.dart';
import '../widget/profile_form_field.dart';
import '../widget/student_info_widget.dart';
import '../widget/updated_info_card.dart';

class UpdateUserScreen extends StatefulWidget {
  const UpdateUserScreen({super.key});

  @override
  State<UpdateUserScreen> createState() => _UpdateUserScreenState();
}

class _UpdateUserScreenState extends State<UpdateUserScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _userIdController = TextEditingController(
    text: AppConstants.defaultUserId,
  );

  final UserController _controller = UserController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {});
      // Điền dữ liệu vào form khi GET thành công
      if (_controller.currentUser != null && !_controller.isLoadingGet) {
        _nameController.text = _controller.currentUser!.name;
        _emailController.text = _controller.currentUser!.email;
        _phoneController.text = _controller.currentUser!.phone;
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _userIdController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _handleLoad() {
    final id = _userIdController.text.trim();
    if (id.isEmpty) {
      _showSnackBar('Vui lòng nhập User ID', isError: true);
      return;
    }
    _controller.loadUser(id);
  }

  void _handleUpdate() async {
    if (!_formKey.currentState!.validate()) return;

    final id = _userIdController.text.trim();
    if (id.isEmpty) {
      _showSnackBar('Vui lòng nhập User ID', isError: true);
      return;
    }

    final updated = UserModel(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
    );

    final success = await _controller.updateUser(id, updated);

    if (success) {
      _showSnackBar('Cập nhật thông tin thành công!');
    } else {
      _showSnackBar(_controller.errorMessage ?? 'Cập nhật thất bại',
          isError: true);
    }
  }

  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle_outline,
              color: Colors.white,
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: isError ? Colors.red.shade600 : Colors.teal.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: const Color(0xFF00897B),
        foregroundColor: Colors.white,
        title: const Text(
          'Bài 4 - Update User Info (PUT API)',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 3,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Student info
            const StudentInfoWidget(),
            const SizedBox(height: 16),

            // Context badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.teal.shade700,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Hồ sơ cá nhân - Cập nhật thông tin user',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
            const SizedBox(height: 16),

            // Step 1: Load user
            _buildSectionCard(
              title: 'Bước 1: Load dữ liệu cũ (GET)',
              icon: Icons.download_rounded,
              child: Column(
                children: [
                  TextFormField(
                    controller: _userIdController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'User ID',
                      hintText: 'Nhập ID user (vd: 1)',
                      prefixIcon: const Icon(Icons.tag,
                          color: Color(0xFF00897B)),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed:
                      _controller.isLoadingGet ? null : _handleLoad,
                      icon: _controller.isLoadingGet
                          ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white))
                          : const Icon(Icons.cloud_download_outlined),
                      label: Text(_controller.isLoadingGet
                          ? 'Đang tải...'
                          : 'Load dữ liệu'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal.shade600,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                  if (_controller.errorMessage != null &&
                      _controller.currentUser == null)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        _controller.errorMessage!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  if (_controller.currentUser != null &&
                      !_controller.isLoadingGet)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Row(
                        children: [
                          const Icon(Icons.check_circle,
                              color: Colors.green, size: 16),
                          const SizedBox(width: 6),
                          Text(
                            'Đã load user: ${_controller.currentUser!.name}',
                            style: const TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Step 2: Edit form
            _buildSectionCard(
              title: 'Bước 2: Chỉnh sửa thông tin',
              icon: Icons.edit_note,
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    ProfileFormField(
                      controller: _nameController,
                      label: 'Họ tên',
                      hint: 'Nhập họ tên...',
                      icon: Icons.person_outline,
                      validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Bắt buộc' : null,
                    ),
                    const SizedBox(height: 14),
                    ProfileFormField(
                      controller: _emailController,
                      label: 'Email',
                      hint: 'Nhập email...',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Bắt buộc' : null,
                    ),
                    const SizedBox(height: 14),
                    ProfileFormField(
                      controller: _phoneController,
                      label: 'Số điện thoại',
                      hint: 'Nhập số điện thoại...',
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Bắt buộc' : null,
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: (_controller.isLoadingPut ||
                            _controller.currentUser == null)
                            ? null
                            : _handleUpdate,
                        icon: _controller.isLoadingPut
                            ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white))
                            : const Icon(Icons.save_outlined),
                        label: Text(_controller.isLoadingPut
                            ? 'Đang cập nhật...'
                            : 'Cập nhật (PUT)'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00897B),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Step 3: Show updated data
            if (_controller.updatedUser != null) ...[
              UpdatedInfoCard(user: _controller.updatedUser!),
              const SizedBox(height: 16),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFF00897B), size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF00695C),
                ),
              ),
            ],
          ),
          const Divider(height: 20),
          child,
        ],
      ),
    );
  }
}