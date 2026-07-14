import 'package:equatable/equatable.dart';

class IssuerRegistrationEntity extends Equatable {
  final String institutionName;
  final String taxCode;
  final String address;
  final String legalRepName;
  final String contactGmail;
  final String phone;
  final String registrantName;

  const IssuerRegistrationEntity({
    required this.institutionName,
    required this.taxCode,
    required this.address,
    required this.legalRepName,
    required this.contactGmail,
    required this.phone,
    required this.registrantName,
  });

  IssuerRegistrationEntity copyWith({
    String? institutionName,
    String? taxCode,
    String? address,
    String? legalRepName,
    String? contactGmail,
    String? phone,
    String? registrantName,
  }) =>
      IssuerRegistrationEntity(
        institutionName: institutionName ?? this.institutionName,
        taxCode: taxCode ?? this.taxCode,
        address: address ?? this.address,
        legalRepName: legalRepName ?? this.legalRepName,
        contactGmail: contactGmail ?? this.contactGmail,
        phone: phone ?? this.phone,
        registrantName: registrantName ?? this.registrantName,
      );

  @override
  List<Object?> get props => [
    institutionName,
    taxCode,
    address,
    legalRepName,
    contactGmail,
    phone,
    registrantName,
  ];
}
