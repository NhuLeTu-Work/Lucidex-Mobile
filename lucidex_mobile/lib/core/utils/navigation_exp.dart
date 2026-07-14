import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:lucidex_mobile/presentation/issuer_registration/views/issuer_registration_screen.dart';

extension AppNavigation on BuildContext {
  void goToIssuerRegistration() => push(IssuerRegistrationScreen.routerName);
}
