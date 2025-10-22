class ServerException implements Exception {
  final String? message;

  ServerException({this.message});
}

class CacheException implements Exception {
  final String? message;

  CacheException({this.message});
}

class ApiException implements Exception {
  final String? message;
  final String? prefix;

  ApiException([this.message, this.prefix]);

  @override
  String toString() => "[$prefix] $message";
}

class TimeoutException extends ApiException {
  TimeoutException([String? message])
      : super(message, "Timeout During Communication: ");
}

class FetchDataException extends ApiException {
  FetchDataException([String? message])
      : super(message, "Error During Communication: ");
}

class BadRequestException extends ApiException {
  BadRequestException([message]) : super(message, "Invalid Request: ");
}

class UnauthorizedException extends ApiException {
  UnauthorizedException([message]) : super(message, "Unauthorized: ");
}

class InvalidInputException extends ApiException {
  InvalidInputException([String? message]) : super(message, "Invalid Input: ");
}