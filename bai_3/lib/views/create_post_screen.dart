import 'package:flutter/material.dart';
import '../controller/post_controller.dart';
import '../models/post_model.dart';
import '../widget/custom_text_field.dart';
import '../widget/response_card.dart';
import '../widget/student_info_widget.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();
  final PostController _postController = PostController();

  @override
  void initState() {
    super.initState();
    _postController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _postController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();

    if (title.isEmpty || body.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng nhập đầy đủ Title và Body!'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final post = PostModel(title: title, body: body);
    _postController.createPost(post);
  }

  void _handleClear() {
    _titleController.clear();
    _bodyController.clear();
    _postController.clearResponse();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1976D2),
        foregroundColor: Colors.white,
        title: const Text(
          'Bài 3 - Create Post (POST API)',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
            const SizedBox(height: 20),

            // Context label
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.blue.shade700,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Mạng xã hội - Tạo bài viết mới',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
            const SizedBox(height: 20),

            // Form card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Tạo bài viết mới',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1565C0),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Title TextField
                  CustomTextField(
                    controller: _titleController,
                    labelText: 'Tiêu đề (Title)',
                    hintText: 'Nhập tiêu đề bài viết...',
                    prefixIcon: Icons.title,
                  ),
                  const SizedBox(height: 16),

                  // Body TextField
                  CustomTextField(
                    controller: _bodyController,
                    labelText: 'Nội dung (Body)',
                    hintText: 'Nhập nội dung bài viết...',
                    maxLines: 4,
                    prefixIcon: Icons.article_outlined,
                  ),
                  const SizedBox(height: 24),

                  // Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _handleClear,
                          icon: const Icon(Icons.clear),
                          label: const Text('Xóa'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton.icon(
                          onPressed: _postController.isLoading
                              ? null
                              : _handleSubmit,
                          icon: _postController.isLoading
                              ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                              : const Icon(Icons.send),
                          label: Text(
                            _postController.isLoading ? 'Đang gửi...' : 'Tạo bài viết',
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1976D2),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Response section
            if (_postController.responseMessage != null)
              ResponseCard(
                isSuccess: _postController.isSuccess,
                message: _postController.responseMessage!,
                responseData: _postController.responseData,
              ),
          ],
        ),
      ),
    );
  }
}