import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:quick_poll_live/core/error/failures.dart';
import 'package:quick_poll_live/core/usecases/usecase.dart';
import 'package:quick_poll_live/features/poll/domain/repositories/poll_repository.dart';

class SubmitVote implements UseCase<Unit, SubmitVoteParams> {
  SubmitVote(this.repository);

  final PollRepository repository;

  @override
  Future<Either<Failure, Unit>> call(SubmitVoteParams params) {
    return repository.submitVote(
      code: params.code,
      optionId: params.optionId,
      uid: params.uid,
    );
  }
}

class SubmitVoteParams extends Equatable {
  const SubmitVoteParams({
    required this.code,
    required this.optionId,
    required this.uid,
  });

  final String code;
  final String optionId;
  final String uid;

  @override
  List<Object?> get props => [code, optionId, uid];
}
