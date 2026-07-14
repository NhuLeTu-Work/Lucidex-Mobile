import 'package:lucidex_mobile/core/cubit/loading/app_loading_cubit.dart';
import 'package:lucidex_mobile/core/widgets/app_loading_overlay.dart';
import 'package:lucidex_mobile/injection_container.dart';
import 'package:lucidex_mobile/core/theme/app_theme.dart';
import 'package:lucidex_mobile/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load();
  await init();

  runApp(const LucidexApp());
}

class LucidexApp extends StatelessWidget {
  const LucidexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AppLoadingCubit>(
      create: (_) => getIt<AppLoadingCubit>(),
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        builder: (context, child) {
          return AppLoadingOverlay(child: child ?? const SizedBox());
        },
      ),
    );
  }
}
