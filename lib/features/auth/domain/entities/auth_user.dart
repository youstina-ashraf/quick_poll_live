import 'package:equatable/equatable.dart';

class AuthUser extends Equatable {
  const AuthUser({required this.uid});

  final String uid;

  @override
  List<Object?> get props => [uid];
}
