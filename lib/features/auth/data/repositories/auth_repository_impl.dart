import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:quick_poll_live/core/error/exceptions.dart';
import 'package:quick_poll_live/core/error/failures.dart';
import 'package:quick_poll_live/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:quick_poll_live/features/auth/domain/entities/auth_user.dart';
import 'package:quick_poll_live/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({required this.remoteDataSource});

  final AuthRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, AuthUser>> ensureSignedIn() async {
    try {
      final uid = await remoteDataSource.ensureSignedIn();
      return Right(AuthUser(uid: uid));
    } on FirebaseAuthException catch (e) {
      if (e.code == 'network-request-failed') {
        return const Left(NetworkFailure());
      }
      return Left(ServerFailure(e.message ?? 'Authentication failed'));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message, statusCode: e.statusCode));
    }
  }
}
