import 'package:dartz/dartz.dart';
import 'package:quick_poll_live/core/error/failures.dart';
import 'package:quick_poll_live/features/auth/domain/entities/auth_user.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthUser>> ensureSignedIn();
}
