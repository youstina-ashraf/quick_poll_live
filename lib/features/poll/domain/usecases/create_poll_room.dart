import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:quick_poll_live/core/error/failures.dart';
import 'package:quick_poll_live/core/usecases/usecase.dart';
import 'package:quick_poll_live/features/poll/domain/repositories/poll_repository.dart';

class CreatePollRoom implements UseCase<String, CreatePollRoomParams> {
  CreatePollRoom(this.repository);

  final PollRepository repository;

  @override
  Future<Either<Failure, String>> call(CreatePollRoomParams params) {
    return repository.createRoom(
      hostId: params.hostId,
      question: params.question,
      options: params.options,
    );
  }
}

class CreatePollRoomParams extends Equatable {
  const CreatePollRoomParams({
    required this.hostId,
    required this.question,
    required this.options,
  });

  final String hostId;
  final String question;
  final List<String> options;

  @override
  List<Object?> get props => [hostId, question, options];
}
