import 'package:lucidex_mobile/core/error/exceptions.dart';
import 'package:lucidex_mobile/core/error/failures.dart';
import 'package:lucidex_mobile/data/datasources/local/issuer_local_data_source.dart';
import 'package:lucidex_mobile/data/datasources/remote/issuer_remote_data_source.dart';
import 'package:lucidex_mobile/domain/entities/issuer_registration_entity.dart';
import 'package:lucidex_mobile/domain/repositories/issuer_repository.dart';
import 'package:dartz/dartz.dart';

class IssuerRepositoryImpl implements IssuerRepository {
  final IssuerRemoteDataSource remoteDataSource;
  final IssuerLocalDataSource localDataSource;

  IssuerRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, void>> registerIssuer(
    IssuerRegistrationEntity entity,
  ) async {
    try {
      await remoteDataSource.registerIssuer(entity);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
