import 'package:dartz/dartz.dart';
import 'package:quick_poll_live/core/error/failures.dart';
import 'package:quick_poll_live/core/usecases/usecase.dart';
import 'package:quick_poll_live/features/poll/domain/repositories/poll_repository.dart';

class CheckRoomExists implements UseCase<bool, String> {
  CheckRoomExists(this.repository);

  final PollRepository repository;

  @override
  Future<Either<Failure, bool>> call(String code) {
    return repository.roomExists(code);
  }
}
