import 'package:lucidex_mobile/injection_container.dart';
import 'package:lucidex_mobile/presentation/issuer_registration/cubit/issuer_registration_cubit.dart';
import 'package:lucidex_mobile/presentation/issuer_registration/views/issuer_registration_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: IssuerRegistrationScreen.routerName,
    routes: [
      GoRoute(
        path: IssuerRegistrationScreen.routerName,
        builder: (context, state) => BlocProvider(
          create: (context) => getIt<IssuerRegistrationCubit>(),
          child: const IssuerRegistrationScreen(),
        ),
      ),
    ],
  );
}
