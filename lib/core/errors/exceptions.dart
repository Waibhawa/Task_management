class TaskException implements Exception {
  final String message;
  final String? code;

  TaskException({
    required this.message,
    this.code,
  });

  @override
  String toString() => 'TaskException: $message${code != null ? ' ($code)' : ''}';
}

class CacheException implements Exception {
  final String message;
  final String? code;

  CacheException({
    required this.message,
    this.code,
  });

  @override
  String toString() => 'CacheException: $message${code != null ? ' ($code)' : ''}';
}

class NetworkException implements Exception {
  final String message;
  final String? code;

  NetworkException({
    required this.message,
    this.code,
  });

  @override
  String toString() => 'NetworkException: $message${code != null ? ' ($code)' : ''}';
}

class NotFoundException implements Exception {
  final String message;
  final String? code;

  NotFoundException({
    required this.message,
    this.code,
  });

  @override
  String toString() => 'NotFoundException: $message${code != null ? ' ($code)' : ''}';
}

class ValidationException implements Exception {
  final String message;
  final String? code;

  ValidationException({
    required this.message,
    this.code,
  });

  @override
  String toString() => 'ValidationException: $message${code != null ? ' ($code)' : ''}';
}
