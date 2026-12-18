import 'package:firebase_auth/firebase_auth.dart';
import 'package:quick_poll_live/core/error/exceptions.dart';

abstract class AuthRemoteDataSource {
  Future<String> ensureSignedIn();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this.auth);

  final FirebaseAuth auth;

  @override
  Future<String> ensureSignedIn() async {
    final current = auth.currentUser;
    if (current != null) return current.uid;

    final credential = await auth.signInAnonymously();
    final user = credential.user;
    if (user == null) {
      throw const ServerException(message: 'Anonymous sign-in failed');
    }
    return user.uid;
  }
}
