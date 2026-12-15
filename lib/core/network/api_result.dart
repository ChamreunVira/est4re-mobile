class ApiResponse<T> {
  final bool success;
  final String message;
  final T data;
  final DateTime timestamp;

  ApiResponse({
    this.success = true,
    required this.message,
    required this.data,
    required this.timestamp,
  });
}
