// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'issuer_registration_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IssuerRegistrationModel _$IssuerRegistrationModelFromJson(
  Map<String, dynamic> json,
) => IssuerRegistrationModel(
  institutionName: json['institution_name'] as String,
  taxCode: json['tax_code'] as String,
  address: json['address'] as String,
  legalRepName: json['legal_rep_name'] as String,
  contactGmail: json['contact_gmail'] as String,
  phone: json['phone'] as String,
  registrantName: json['registrant_name'] as String,
);

Map<String, dynamic> _$IssuerRegistrationModelToJson(
  IssuerRegistrationModel instance,
) => <String, dynamic>{
  'institution_name': instance.institutionName,
  'tax_code': instance.taxCode,
  'address': instance.address,
  'legal_rep_name': instance.legalRepName,
  'contact_gmail': instance.contactGmail,
  'phone': instance.phone,
  'registrant_name': instance.registrantName,
};
