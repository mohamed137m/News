extension DateTimeFormatter on DateTime {
    String formatDate() {
    final diff = DateTime.now().difference(this);
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes} minutes ago';
    }
    if (diff.inHours < 24) {
      return '${diff.inHours} hours ago';
    }
    if (diff.inDays < 30) {
      return '${diff.inDays} days ago';
    }
    if (diff.inDays < 365) {
      final months = (diff.inDays / 30).floor();
      return '$months months ago';
    }
    final years = (diff.inDays / 365).floor();
    return '$years years ago';
  }

}