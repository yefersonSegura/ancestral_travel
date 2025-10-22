import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  const Failure();
  @override
  List<Object> get props => [];
}

class FirebaseFailure extends Failure {
  final String message;
  const FirebaseFailure(this.message);
  @override
  String toString() => 'Service($message)';
}

class AuthenticationFailure extends Failure {}

class CacheFailure extends Failure {}

class LoginFailure extends Failure {}

class UserCancelLoginFailure extends Failure {}

class NotFountUserState extends Failure {}

class ExpiredToken extends Failure {}
class SurveryCompleted extends Failure {}

class ServerFailure extends Failure {
  final String message;
  const ServerFailure(this.message);
}

class Refresh extends Failure {
  final bool status;
  const Refresh(this.status);
}

class NonConnectionFailure extends Failure {}

class AccountExistsWithDifferentCredentialFailure extends Failure {}
