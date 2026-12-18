import 'package:dartz/dartz.dart';
import 'package:quick_poll_live/core/error/failures.dart';
import 'package:quick_poll_live/features/poll/domain/entities/poll_question.dart';
import 'package:quick_poll_live/features/poll/domain/entities/poll_room.dart';

abstract class PollRepository {
  /// Creates a room and returns its 6-character code.
  Future<Either<Failure, String>> createRoom({
    required String hostId,
    required String question,
    required List<String> options,
  });

  Future<Either<Failure, bool>> roomExists(String code);

  Stream<Either<Failure, PollRoom>> watchRoom({
    required String code,
    required String uid,
  });

  Stream<Either<Failure, List<PollQuestion>>> watchQuestions(String code);

  Future<Either<Failure, Unit>> submitVote({
    required String code,
    required String optionId,
    required String uid,
  });

  Future<Either<Failure, Unit>> submitQuestion({
    required String code,
    required String text,
    required String authorId,
  });

  Future<Either<Failure, Unit>> toggleUpvote({
    required String code,
    required String questionId,
    required String uid,
  });

  Future<Either<Failure, Unit>> setRoomOpen({
    required String code,
    required bool isOpen,
  });
}
