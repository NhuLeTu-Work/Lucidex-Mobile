import 'package:equatable/equatable.dart';

const _nullValue = Object();

enum IssuerRegistrationStatus {
  initial,
  loading,
  success,
  failure,
}

class IssuerRegistrationState extends Equatable {
  final IssuerRegistrationStatus status;
  final String? errorMessage;
  final String? successMessage;

  final String? institutionNameError;
  final String? taxCodeError;
  final String? addressError;
  final String? legalRepNameError;
  final String? contactGmailError;
  final String? phoneError;
  final String? registrantNameError;

  const IssuerRegistrationState({
    this.status = IssuerRegistrationStatus.initial,
    this.errorMessage,
    this.successMessage,
    this.institutionNameError,
    this.taxCodeError,
    this.addressError,
    this.legalRepNameError,
    this.contactGmailError,
    this.phoneError,
    this.registrantNameError,
  });

  bool get hasErrors =>
      institutionNameError != null ||
      taxCodeError != null ||
      addressError != null ||
      legalRepNameError != null ||
      contactGmailError != null ||
      phoneError != null ||
      registrantNameError != null;

  IssuerRegistrationState copyWith({
    IssuerRegistrationStatus? status,
    Object? errorMessage = _nullValue,
    Object? successMessage = _nullValue,
    Object? institutionNameError = _nullValue,
    Object? taxCodeError = _nullValue,
    Object? addressError = _nullValue,
    Object? legalRepNameError = _nullValue,
    Object? contactGmailError = _nullValue,
    Object? phoneError = _nullValue,
    Object? registrantNameError = _nullValue,
  }) =>
      IssuerRegistrationState(
        status: status ?? this.status,
        errorMessage: identical(errorMessage, _nullValue)
            ? this.errorMessage
            : errorMessage as String?,
        successMessage: identical(successMessage, _nullValue)
            ? this.successMessage
            : successMessage as String?,
        institutionNameError: identical(institutionNameError, _nullValue)
            ? this.institutionNameError
            : institutionNameError as String?,
        taxCodeError: identical(taxCodeError, _nullValue)
            ? this.taxCodeError
            : taxCodeError as String?,
        addressError: identical(addressError, _nullValue)
            ? this.addressError
            : addressError as String?,
        legalRepNameError: identical(legalRepNameError, _nullValue)
            ? this.legalRepNameError
            : legalRepNameError as String?,
        contactGmailError: identical(contactGmailError, _nullValue)
            ? this.contactGmailError
            : contactGmailError as String?,
        phoneError: identical(phoneError, _nullValue)
            ? this.phoneError
            : phoneError as String?,
        registrantNameError: identical(registrantNameError, _nullValue)
            ? this.registrantNameError
            : registrantNameError as String?,
      );

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    successMessage,
    institutionNameError,
    taxCodeError,
    addressError,
    legalRepNameError,
    contactGmailError,
    phoneError,
    registrantNameError,
  ];
}
