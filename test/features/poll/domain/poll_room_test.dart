import 'package:flutter_test/flutter_test.dart';
import 'package:quick_poll_live/features/poll/domain/entities/poll_option.dart';
import 'package:quick_poll_live/features/poll/domain/entities/poll_room.dart';

void main() {
  const room = PollRoom(
    code: 'ABC123',
    hostId: 'host',
    question: 'Best language?',
    isOpen: true,
    options: [
      PollOption(id: 'a', label: 'Dart', votes: 3),
      PollOption(id: 'b', label: 'Kotlin', votes: 1),
    ],
  );

  test('totalVotes sums all options', () {
    expect(room.totalVotes, 4);
  });

  test('fraction and percentage are computed from votes', () {
    expect(room.fractionFor('a'), 0.75);
    expect(room.percentageFor('b'), 25);
  });

  test('fraction is 0 when there are no votes or unknown option', () {
    const empty = PollRoom(
      code: 'X',
      hostId: 'h',
      question: 'q',
      isOpen: true,
      options: [PollOption(id: 'a', label: 'A', votes: 0)],
    );
    expect(empty.fractionFor('a'), 0);
    expect(room.fractionFor('missing'), 0);
  });

  test('isHost compares against hostId', () {
    expect(room.isHost('host'), true);
    expect(room.isHost('other'), false);
  });
}
