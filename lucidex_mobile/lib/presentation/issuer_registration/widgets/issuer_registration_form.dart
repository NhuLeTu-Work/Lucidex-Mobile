import 'package:lucidex_mobile/core/theme/app_color.dart';
import 'package:lucidex_mobile/core/theme/text_style.dart';
import 'package:lucidex_mobile/core/widgets/app_text_form_field.dart';
import 'package:flutter/material.dart';

class IssuerRegistrationForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController institutionNameController;
  final TextEditingController taxCodeController;
  final TextEditingController addressController;
  final TextEditingController legalRepNameController;
  final TextEditingController contactGmailController;
  final TextEditingController phoneController;
  final TextEditingController registrantNameController;

  final String? institutionNameError;
  final String? taxCodeError;
  final String? addressError;
  final String? legalRepNameError;
  final String? contactGmailError;
  final String? phoneError;
  final String? registrantNameError;

  const IssuerRegistrationForm({
    super.key,
    required this.formKey,
    required this.institutionNameController,
    required this.taxCodeController,
    required this.addressController,
    required this.legalRepNameController,
    required this.contactGmailController,
    required this.phoneController,
    required this.registrantNameController,
    this.institutionNameError,
    this.taxCodeError,
    this.addressError,
    this.legalRepNameError,
    this.contactGmailError,
    this.phoneError,
    this.registrantNameError,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          _buildField(
            controller: institutionNameController,
            labelText: "Institution Name",
            hintText: "Enter institution name",
            prefixIcon: Icons.business,
            error: institutionNameError,
          ),
          _buildField(
            controller: taxCodeController,
            labelText: "Tax Code",
            hintText: "Enter tax code (10-13 digits)",
            prefixIcon: Icons.receipt_long,
            error: taxCodeError,
          ),
          _buildField(
            controller: addressController,
            labelText: "Address",
            hintText: "Enter address",
            prefixIcon: Icons.location_on_outlined,
            error: addressError,
          ),
          _buildField(
            controller: legalRepNameController,
            labelText: "Legal Representative Name",
            hintText: "Enter legal representative name",
            prefixIcon: Icons.person_outline,
            error: legalRepNameError,
          ),
          _buildField(
            controller: contactGmailController,
            labelText: "Contact Gmail",
            hintText: "Enter contact email",
            prefixIcon: Icons.email_outlined,
            error: contactGmailError,
          ),
          _buildField(
            controller: phoneController,
            labelText: "Phone Number",
            hintText: "Enter phone number",
            prefixIcon: Icons.phone_outlined,
            error: phoneError,
          ),
          _buildField(
            controller: registrantNameController,
            labelText: "Registrant Name",
            hintText: "Enter registrant name",
            prefixIcon: Icons.person_pin_outlined,
            error: registrantNameError,
          ),
        ],
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String labelText,
    required String hintText,
    required IconData prefixIcon,
    required String? error,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTextFormField(
            controller: controller,
            labelText: labelText,
            hintText: hintText,
            prefixIcon: prefixIcon,
          ),
          if (error != null) ...[
            const SizedBox(height: 4),
            Text(
              error,
              style: AppTextStyles.caption.copyWith(color: AppColor.error),
            ),
          ],
        ],
      ),
    );
  }
}
