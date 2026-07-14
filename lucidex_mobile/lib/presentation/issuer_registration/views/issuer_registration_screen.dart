import 'package:lucidex_mobile/core/theme/app_color.dart';
import 'package:lucidex_mobile/core/theme/text_style.dart';
import 'package:lucidex_mobile/core/utils/widget_padding.dart';
import 'package:lucidex_mobile/core/widgets/app_alert_dialog.dart';
import 'package:lucidex_mobile/core/widgets/app_loading_overlay.dart';
import 'package:lucidex_mobile/core/widgets/submit_button.dart';
import 'package:lucidex_mobile/presentation/issuer_registration/cubit/issuer_registration_cubit.dart';
import 'package:lucidex_mobile/presentation/issuer_registration/cubit/issuer_registration_state.dart';
import 'package:lucidex_mobile/presentation/issuer_registration/widgets/issuer_registration_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class IssuerRegistrationScreen extends StatefulWidget {
  static const routerName = "/issuer-registration";
  const IssuerRegistrationScreen({super.key});

  @override
  State<IssuerRegistrationScreen> createState() =>
      _IssuerRegistrationScreenState();
}

class _IssuerRegistrationScreenState extends State<IssuerRegistrationScreen> {
  late final IssuerRegistrationCubit _cubit;

  final _formKey = GlobalKey<FormState>();
  final institutionNameController = TextEditingController();
  final taxCodeController = TextEditingController();
  final addressController = TextEditingController();
  final legalRepNameController = TextEditingController();
  final contactGmailController = TextEditingController();
  final phoneController = TextEditingController();
  final registrantNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _cubit = context.read<IssuerRegistrationCubit>();
    institutionNameController.addListener(_onInstitutionNameChanged);
    taxCodeController.addListener(_onTaxCodeChanged);
    addressController.addListener(_onAddressChanged);
    legalRepNameController.addListener(_onLegalRepNameChanged);
    contactGmailController.addListener(_onContactGmailChanged);
    phoneController.addListener(_onPhoneChanged);
    registrantNameController.addListener(_onRegistrantNameChanged);
  }

  void _onInstitutionNameChanged() {
    if (_cubit.state.institutionNameError != null) {
      _cubit.clearInstitutionNameError();
    }
  }

  void _onTaxCodeChanged() {
    if (_cubit.state.taxCodeError != null) {
      _cubit.clearTaxCodeError();
    }
  }

  void _onAddressChanged() {
    if (_cubit.state.addressError != null) {
      _cubit.clearAddressError();
    }
  }

  void _onLegalRepNameChanged() {
    if (_cubit.state.legalRepNameError != null) {
      _cubit.clearLegalRepNameError();
    }
  }

  void _onContactGmailChanged() {
    if (_cubit.state.contactGmailError != null) {
      _cubit.clearContactGmailError();
    }
  }

  void _onPhoneChanged() {
    if (_cubit.state.phoneError != null) {
      _cubit.clearPhoneError();
    }
  }

  void _onRegistrantNameChanged() {
    if (_cubit.state.registrantNameError != null) {
      _cubit.clearRegistrantNameError();
    }
  }

  @override
  void dispose() {
    institutionNameController.removeListener(_onInstitutionNameChanged);
    taxCodeController.removeListener(_onTaxCodeChanged);
    addressController.removeListener(_onAddressChanged);
    legalRepNameController.removeListener(_onLegalRepNameChanged);
    contactGmailController.removeListener(_onContactGmailChanged);
    phoneController.removeListener(_onPhoneChanged);
    registrantNameController.removeListener(_onRegistrantNameChanged);
    institutionNameController.dispose();
    taxCodeController.dispose();
    addressController.dispose();
    legalRepNameController.dispose();
    contactGmailController.dispose();
    phoneController.dispose();
    registrantNameController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _cubit.registerIssuer(
        institutionName: institutionNameController.text,
        taxCode: taxCodeController.text,
        address: addressController.text,
        legalRepName: legalRepNameController.text,
        contactGmail: contactGmailController.text,
        phone: phoneController.text,
        registrantName: registrantNameController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Issuer Registration"),
        backgroundColor: AppColor.primary,
        foregroundColor: AppColor.white,
      ),
      body: BlocConsumer<IssuerRegistrationCubit, IssuerRegistrationState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == IssuerRegistrationStatus.loading) {
            context.showLoading("Submitting registration...");
          }
          if (state.status == IssuerRegistrationStatus.success ||
              state.status == IssuerRegistrationStatus.failure) {
            context.hideLoading();
          }
          if (state.status == IssuerRegistrationStatus.failure) {
            showDialog(
              context: context,
              builder: (_) => AppAlertDialog(
                icon: Icons.error_outline,
                color: AppColor.error,
                title: "Registration Failed",
                message: state.errorMessage ?? "An unknown error occurred",
                buttonLabel: "OK",
                onConfirm: () => Navigator.pop(context),
              ),
            );
          }
          if (state.status == IssuerRegistrationStatus.success) {
            showDialog(
              context: context,
              builder: (_) => AppAlertDialog(
                icon: Icons.check_circle_outline,
                color: AppColor.success,
                title: "Registration Successful",
                message: state.successMessage,
                buttonLabel: "OK",
                onConfirm: () {
                  Navigator.pop(context);
                  _cubit.resetStatus();
                },
              ),
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Register Your Institution",
                  style: AppTextStyles.heading2,
                ),
                const SizedBox(height: 8),
                Text(
                  "Please fill in all the information below",
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColor.grey,
                  ),
                ),
                const SizedBox(height: 24),

                IssuerRegistrationForm(
                  formKey: _formKey,
                  institutionNameController: institutionNameController,
                  taxCodeController: taxCodeController,
                  addressController: addressController,
                  legalRepNameController: legalRepNameController,
                  contactGmailController: contactGmailController,
                  phoneController: phoneController,
                  registrantNameController: registrantNameController,
                  institutionNameError: state.institutionNameError,
                  taxCodeError: state.taxCodeError,
                  addressError: state.addressError,
                  legalRepNameError: state.legalRepNameError,
                  contactGmailError: state.contactGmailError,
                  phoneError: state.phoneError,
                  registrantNameError: state.registrantNameError,
                ),

                const SizedBox(height: 24),
                SubmitButton(
                  controllers: [
                    institutionNameController,
                    taxCodeController,
                    addressController,
                    legalRepNameController,
                    contactGmailController,
                    phoneController,
                    registrantNameController,
                  ],
                  onPressed: () => _submit(),
                  label: "Submit Registration",
                  isLoading: state.status == IssuerRegistrationStatus.loading,
                ),
              ],
            ),
          ).paddingBottom(32);
        },
      ),
    );
  }
}
