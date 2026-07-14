import 'package:json_annotation/json_annotation.dart';
import 'package:lucidex_mobile/domain/entities/issuer_registration_entity.dart';

part 'issuer_registration_model.g.dart';

@JsonSerializable()
class IssuerRegistrationModel {
  @JsonKey(name: "institution_name")
  final String institutionName;
  @JsonKey(name: "tax_code")
  final String taxCode;
  final String address;
  @JsonKey(name: "legal_rep_name")
  final String legalRepName;
  @JsonKey(name: "contact_gmail")
  final String contactGmail;
  final String phone;
  @JsonKey(name: "registrant_name")
  final String registrantName;

  const IssuerRegistrationModel({
    required this.institutionName,
    required this.taxCode,
    required this.address,
    required this.legalRepName,
    required this.contactGmail,
    required this.phone,
    required this.registrantName,
  });

  factory IssuerRegistrationModel.fromJson(Map<String, dynamic> json) =>
      _$IssuerRegistrationModelFromJson(json);
  Map<String, dynamic> toJson() => _$IssuerRegistrationModelToJson(this);

  IssuerRegistrationEntity toEntity() => IssuerRegistrationEntity(
    institutionName: institutionName,
    taxCode: taxCode,
    address: address,
    legalRepName: legalRepName,
    contactGmail: contactGmail,
    phone: phone,
    registrantName: registrantName,
  );

  factory IssuerRegistrationModel.fromEntity(
    IssuerRegistrationEntity entity,
  ) =>
      IssuerRegistrationModel(
        institutionName: entity.institutionName,
        taxCode: entity.taxCode,
        address: entity.address,
        legalRepName: entity.legalRepName,
        contactGmail: entity.contactGmail,
        phone: entity.phone,
        registrantName: entity.registrantName,
      );
}
