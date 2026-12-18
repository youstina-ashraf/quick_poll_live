import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:quick_poll_live/core/error/failures.dart';
import 'package:quick_poll_live/core/usecases/usecase.dart';
import 'package:quick_poll_live/features/poll/domain/repositories/poll_repository.dart';

class SubmitQuestion implements UseCase<Unit, SubmitQuestionParams> {
  SubmitQuestion(this.repository);

  final PollRepository repository;

  @override
  Future<Either<Failure, Unit>> call(SubmitQuestionParams params) {
    return repository.submitQuestion(
      code: params.code,
      text: params.text,
      authorId: params.authorId,
    );
  }
}

class SubmitQuestionParams extends Equatable {
  const SubmitQuestionParams({
    required this.code,
    required this.text,
    required this.authorId,
  });

  final String code;
  final String text;
  final String authorId;

  @override
  List<Object?> get props => [code, text, authorId];
}
