import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/scheduler.dart';
import 'core/connectivity/connectivity_cubit.dart';
import 'core/routing/app_router.dart';
import 'core/routing/routes.dart';
import 'core/widgets/app_messenger.dart';

class LumiOrdersApp extends StatelessWidget {
  final AppRouter appRouter;

  const LumiOrdersApp({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      ensureScreenSize: true,
      builder: (context, child) {
        return child!;
      },
      child: MaterialApp(
        scaffoldMessengerKey: scaffoldMessengerKey,
        debugShowCheckedModeBanner: false,
        title: 'Lumi Orders',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFFF80AB), // pastel pink seed
            brightness: Brightness.light,
          ),
          scaffoldBackgroundColor: const Color(0xFFF8FBFF),
          useMaterial3: true,
        ),
        initialRoute: Routes.productsscreen,
        onGenerateRoute: appRouter.generateRoute,
        builder: (context, child) {
          return BlocProvider(
            create: (_) => ConnectivityCubit(),
            child: BlocListener<ConnectivityCubit, ConnectivityState>(
              listenWhen: (previous, current) => previous.runtimeType != current.runtimeType,
              listener: (_, state) {
                void show(SnackBar bar) {
                  SchedulerBinding.instance.addPostFrameCallback((_) {
                    final messenger =
                        scaffoldMessengerKey.currentState ?? ScaffoldMessenger.maybeOf(context);
                    messenger
                      ?..hideCurrentSnackBar()
                      ..showSnackBar(bar);
                  });
                }

                if (state is ConnectivityOffline) {
                  show(
                    const SnackBar(
                      content: Text('النت قطع'),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 3),
                    ),
                  );
                  return;
                }

                if (state is ConnectivityOnline) {
                  show(
                    const SnackBar(
                      content: Text('النت رجع'),
                      backgroundColor: Colors.green,
                      duration: Duration(seconds: 2),
                    ),
                  );
                }
              },
              child: child ?? const SizedBox.shrink(),
            ),
          );
        },
      ),
    );
  }
}
