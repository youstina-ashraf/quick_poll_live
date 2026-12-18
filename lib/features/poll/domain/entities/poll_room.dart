import 'package:equatable/equatable.dart';
import 'package:quick_poll_live/features/poll/domain/entities/poll_option.dart';

class PollRoom extends Equatable {
  const PollRoom({
    required this.code,
    required this.hostId,
    required this.question,
    required this.isOpen,
    required this.options,
    this.userVotedOptionId,
  });

  final String code;
  final String hostId;
  final String question;
  final bool isOpen;
  final List<PollOption> options;
  final String? userVotedOptionId;

  int get totalVotes => options.fold(0, (sum, o) => sum + o.votes);

  bool get hasVoted => userVotedOptionId != null;

  bool isHost(String uid) => hostId == uid;

  double fractionFor(String optionId) {
    final total = totalVotes;
    if (total == 0) return 0;
    final option = options.where((o) => o.id == optionId);
    if (option.isEmpty) return 0;
    return option.first.votes / total;
  }

  double percentageFor(String optionId) => fractionFor(optionId) * 100;

  @override
  List<Object?> get props =>
      [code, hostId, question, isOpen, options, userVotedOptionId];
}
