import 'package:flutter/material.dart';
import '../controllers/user_controller.dart';
import '../models/user_model.dart';
import '../widgets/user_card.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';
import 'user_detail_screen.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  final UserController _controller = UserController();
  late Future<List<User>> _futureUsers;

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  void _loadUsers() {
    setState(() {
      _futureUsers = _controller.fetchUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '📋 Danh Bạ',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Tải lại',
            onPressed: _loadUsers,
          ),
        ],
      ),
      body: FutureBuilder<List<User>>(
        future: _futureUsers,
        builder: (context, snapshot) {
          // Trạng thái đang chờ → hiển thị loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget();
          }

          // Có lỗi → hiển thị error widget
          if (snapshot.hasError) {
            return ErrorDisplayWidget(
              message: snapshot.error.toString().replaceFirst('Exception: ', ''),
              onRetry: _loadUsers,
            );
          }

          // Không có dữ liệu (null hoặc rỗng)
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('Không có user nào.', style: TextStyle(color: Colors.grey)),
            );
          }

          // Có data → hiển thị ListView
          final users = snapshot.data!;
          return Column(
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
              // Header thống kê
              Container(
                width: double.infinity,
                color: const Color(0xFFE3F2FD),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Text(
                  'Tổng cộng: ${users.length} liên hệ',
                  style: const TextStyle(
                    color: Color(0xFF1976D2),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              // Danh sách user
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    final user = users[index];
                    return UserCard(
                      user: user,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => UserDetailScreen(user: user),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}