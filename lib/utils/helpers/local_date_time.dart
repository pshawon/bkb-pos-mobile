class LocalDateTime {
  String _formatDate(DateTime date) {
    final localDate = date.toLocal();
    return '${localDate.day.toString().padLeft(2, '0')}.'
        '${localDate.month.toString().padLeft(2, '0')}.'
        '${localDate.year}';
  }

  String _formatTime(DateTime date) {
    final localDate = date.toLocal();
    final hour = localDate.hour % 12;
    return '${hour == 0 ? 12 : hour}:'
        '${localDate.minute.toString().padLeft(2, '0')} '
        '${localDate.hour < 12 ? 'AM' : 'PM'}';
  }


}