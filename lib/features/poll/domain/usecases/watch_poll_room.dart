import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:quick_poll_live/core/error/failures.dart';
import 'package:quick_poll_live/core/usecases/usecase.dart';
import 'package:quick_poll_live/features/poll/domain/entities/poll_room.dart';
import 'package:quick_poll_live/features/poll/domain/repositories/poll_repository.dart';

class WatchPollRoom implements StreamUseCase<PollRoom, WatchPollRoomParams> {
  WatchPollRoom(this.repository);

  final PollRepository repository;

  @override
  Stream<Either<Failure, PollRoom>> call(WatchPollRoomParams params) {
    return repository.watchRoom(code: params.code, uid: params.uid);
  }
}

class WatchPollRoomParams extends Equatable {
  const WatchPollRoomParams({required this.code, required this.uid});

  final String code;
  final String uid;

  @override
  List<Object?> get props => [code, uid];
}
