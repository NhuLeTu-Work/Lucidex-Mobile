import 'package:lucidex_mobile/core/error/failures.dart';
import 'package:lucidex_mobile/domain/entities/issuer_registration_entity.dart';
import 'package:lucidex_mobile/domain/repositories/issuer_repository.dart';
import 'package:dartz/dartz.dart';

class RegisterIssuerUsecase {
  final IssuerRepository repository;

  RegisterIssuerUsecase({required this.repository});

  Future<Either<Failure, void>> call(IssuerRegistrationEntity entity) async {
    return await repository.registerIssuer(entity);
  }
}
