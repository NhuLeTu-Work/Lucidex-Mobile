import 'package:lucidex_mobile/core/error/failures.dart';
import 'package:lucidex_mobile/domain/entities/issuer_registration_entity.dart';
import 'package:dartz/dartz.dart';

abstract class IssuerRepository {
  Future<Either<Failure, void>> registerIssuer(
    IssuerRegistrationEntity entity,
  );
}
