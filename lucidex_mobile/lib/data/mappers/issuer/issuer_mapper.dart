import 'package:lucidex_mobile/data/models/issuer/issuer_registration_model.dart';
import 'package:lucidex_mobile/domain/entities/issuer_registration_entity.dart';

class IssuerMapper {
  static IssuerRegistrationEntity fromModel(IssuerRegistrationModel model) =>
      model.toEntity();

  static IssuerRegistrationModel toModel(IssuerRegistrationEntity entity) =>
      IssuerRegistrationModel.fromEntity(entity);
}
