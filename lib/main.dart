import 'package:bravoo/core/build_config.dart';
import 'package:bravoo/presentation/features/controller/google_controller.dart';
import 'package:bravoo/presentation/shared/utils/utils.dart';
import 'package:bravoo/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:toastification/toastification.dart';

void main() async {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  );

  final googleSignIn = GoogleSignIn.instance;

  await dotenv.load(fileName: ".env");

  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );

  await googleSignIn.initialize(
    clientId: dotenv.env['BRAVOO_IOS_CLIENT_ID'],
    serverClientId: dotenv.env['BRAVOO_WEB_CLIENT_ID'],
  );
 
  runApp(
    ProviderScope(
      overrides: [googleSignInProvider.overrideWithValue(googleSignIn)],
      child: const MainApp(),
    ),
  );
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, _) {
          return ToastificationWrapper(
            child: MaterialApp.router(
              themeMode: ThemeMode.light,
              routerConfig: router,
              title: BuildConfig.appName,
              debugShowCheckedModeBanner: false,
              builder: (context, child) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  ErrorHandlerToast.setGlobalContext(context);
                });
                return child!;
              },
            ),
          );
        },
      ),
    );
  }
}
