class AppHelper {
  AppHelper._();

  static String getInitials(String name) {
    if (name.trim().isEmpty) return '?';
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    }
    return parts.first[0].toUpperCase();
  }

  static int getAvatarColor(int userId) {
    const colors = [
      0xFF1976D2,
      0xFF388E3C,
      0xFFD32F2F,
      0xFF7B1FA2,
      0xFFF57C00,
      0xFF0097A7,
      0xFF5D4037,
      0xFF455A64,
      0xFFE91E63,
      0xFF009688,
    ];
    return colors[userId % colors.length];
  }
}