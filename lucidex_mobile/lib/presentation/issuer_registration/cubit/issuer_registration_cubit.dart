import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucidex_mobile/core/utils/validators.dart';
import 'package:lucidex_mobile/domain/entities/issuer_registration_entity.dart';
import 'package:lucidex_mobile/domain/usecase/issuer/register_issuer_usecase.dart';
import 'package:lucidex_mobile/presentation/issuer_registration/cubit/issuer_registration_state.dart';

class IssuerRegistrationCubit extends Cubit<IssuerRegistrationState> {
  final RegisterIssuerUsecase registerIssuerUsecase;

  IssuerRegistrationCubit({
    required this.registerIssuerUsecase,
  }) : super(const IssuerRegistrationState());

  void clearFieldErrors() {
    emit(
      state.copyWith(
        institutionNameError: null,
        taxCodeError: null,
        addressError: null,
        legalRepNameError: null,
        contactGmailError: null,
        phoneError: null,
        registrantNameError: null,
        errorMessage: null,
      ),
    );
  }

  void clearInstitutionNameError() {
    if (state.institutionNameError != null) {
      emit(state.copyWith(institutionNameError: null));
    }
  }

  void clearTaxCodeError() {
    if (state.taxCodeError != null) {
      emit(state.copyWith(taxCodeError: null));
    }
  }

  void clearAddressError() {
    if (state.addressError != null) {
      emit(state.copyWith(addressError: null));
    }
  }

  void clearLegalRepNameError() {
    if (state.legalRepNameError != null) {
      emit(state.copyWith(legalRepNameError: null));
    }
  }

  void clearContactGmailError() {
    if (state.contactGmailError != null) {
      emit(state.copyWith(contactGmailError: null));
    }
  }

  void clearPhoneError() {
    if (state.phoneError != null) {
      emit(state.copyWith(phoneError: null));
    }
  }

  void clearRegistrantNameError() {
    if (state.registrantNameError != null) {
      emit(state.copyWith(registrantNameError: null));
    }
  }

  Future<void> registerIssuer({
    required String institutionName,
    required String taxCode,
    required String address,
    required String legalRepName,
    required String contactGmail,
    required String phone,
    required String registrantName,
  }) async {
    clearFieldErrors();

    final institutionNameErr = Validators.validateInstitutionName(
      institutionName,
    );
    final taxCodeErr = Validators.validateTaxCode(taxCode);
    final addressErr = Validators.validateAddress(address);
    final legalRepNameErr = Validators.validateLegalRepName(legalRepName);
    final contactGmailErr = Validators.validateEmail(contactGmail);
    final phoneErr = Validators.validatePhone(phone);
    final registrantNameErr = Validators.validateRegistrantName(registrantName);

    if (institutionNameErr != null ||
        taxCodeErr != null ||
        addressErr != null ||
        legalRepNameErr != null ||
        contactGmailErr != null ||
        phoneErr != null ||
        registrantNameErr != null) {
      emit(
        state.copyWith(
          institutionNameError: institutionNameErr,
          taxCodeError: taxCodeErr,
          addressError: addressErr,
          legalRepNameError: legalRepNameErr,
          contactGmailError: contactGmailErr,
          phoneError: phoneErr,
          registrantNameError: registrantNameErr,
        ),
      );
      return;
    }

    emit(state.copyWith(status: IssuerRegistrationStatus.loading));

    final entity = IssuerRegistrationEntity(
      institutionName: institutionName.trim(),
      taxCode: taxCode.trim(),
      address: address.trim(),
      legalRepName: legalRepName.trim(),
      contactGmail: contactGmail.trim(),
      phone: phone.trim(),
      registrantName: registrantName.trim(),
    );

    final result = await registerIssuerUsecase(entity);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: IssuerRegistrationStatus.failure,
            errorMessage: failure.message,
          ),
        );
      },
      (_) {
        emit(
          state.copyWith(
            status: IssuerRegistrationStatus.success,
            successMessage: "Registration submitted successfully!",
          ),
        );
      },
    );
  }

  Future<void> resetStatus() async {
    emit(const IssuerRegistrationState());
  }
}
