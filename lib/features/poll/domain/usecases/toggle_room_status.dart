import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:quick_poll_live/core/error/failures.dart';
import 'package:quick_poll_live/core/usecases/usecase.dart';
import 'package:quick_poll_live/features/poll/domain/repositories/poll_repository.dart';

class ToggleRoomStatus implements UseCase<Unit, ToggleRoomStatusParams> {
  ToggleRoomStatus(this.repository);

  final PollRepository repository;

  @override
  Future<Either<Failure, Unit>> call(ToggleRoomStatusParams params) {
    return repository.setRoomOpen(code: params.code, isOpen: params.isOpen);
  }
}

class ToggleRoomStatusParams extends Equatable {
  const ToggleRoomStatusParams({required this.code, required this.isOpen});

  final String code;
  final bool isOpen;

  @override
  List<Object?> get props => [code, isOpen];
}
