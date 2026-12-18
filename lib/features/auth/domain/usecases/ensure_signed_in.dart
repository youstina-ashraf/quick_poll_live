import 'package:dartz/dartz.dart';
import 'package:quick_poll_live/core/error/failures.dart';
import 'package:quick_poll_live/core/usecases/usecase.dart';
import 'package:quick_poll_live/features/auth/domain/entities/auth_user.dart';
import 'package:quick_poll_live/features/auth/domain/repositories/auth_repository.dart';

class EnsureSignedIn implements UseCase<AuthUser, NoParams> {
  EnsureSignedIn(this.repository);

  final AuthRepository repository;

  @override
  Future<Either<Failure, AuthUser>> call(NoParams params) {
    return repository.ensureSignedIn();
  }
}
