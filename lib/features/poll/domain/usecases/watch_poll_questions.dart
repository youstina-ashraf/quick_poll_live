import 'package:dartz/dartz.dart';
import 'package:quick_poll_live/core/error/failures.dart';
import 'package:quick_poll_live/core/usecases/usecase.dart';
import 'package:quick_poll_live/features/poll/domain/entities/poll_question.dart';
import 'package:quick_poll_live/features/poll/domain/repositories/poll_repository.dart';

class WatchPollQuestions implements StreamUseCase<List<PollQuestion>, String> {
  WatchPollQuestions(this.repository);

  final PollRepository repository;

  @override
  Stream<Either<Failure, List<PollQuestion>>> call(String code) {
    return repository.watchQuestions(code);
  }
}
