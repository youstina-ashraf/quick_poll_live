import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:quick_poll_live/core/error/failures.dart';
import 'package:quick_poll_live/core/usecases/usecase.dart';
import 'package:quick_poll_live/features/poll/domain/repositories/poll_repository.dart';

class ToggleQuestionUpvote
    implements UseCase<Unit, ToggleQuestionUpvoteParams> {
  ToggleQuestionUpvote(this.repository);

  final PollRepository repository;

  @override
  Future<Either<Failure, Unit>> call(ToggleQuestionUpvoteParams params) {
    return repository.toggleUpvote(
      code: params.code,
      questionId: params.questionId,
      uid: params.uid,
    );
  }
}

class ToggleQuestionUpvoteParams extends Equatable {
  const ToggleQuestionUpvoteParams({
    required this.code,
    required this.questionId,
    required this.uid,
  });

  final String code;
  final String questionId;
  final String uid;

  @override
  List<Object?> get props => [code, questionId, uid];
}
