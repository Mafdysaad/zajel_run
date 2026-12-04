import 'package:go_router/go_router.dart';
import 'package:zajel_run/app.dart';
import 'package:zajel_run/core/service/service_locator.dart';
import 'package:zajel_run/features/auth/persention/view/forgotpassword.dart';
import 'package:zajel_run/features/auth/persention/view/login.dart';
import 'package:zajel_run/features/auth/persention/view/resetPassword.dart';
import 'package:zajel_run/features/auth/persention/view/sinup.dart';
import 'package:zajel_run/features/auth/persention/view/verify_account.dart';
import 'package:zajel_run/features/auth/persention/viewmodle/manger/cubit/auth_cubit.dart';
import 'package:zajel_run/features/driver/driverApp.dart';
import 'package:zajel_run/features/driver/pages/trip_details_page.dart';
import 'package:zajel_run/features/passenger/homepage/notifiction_screen.dart';
import 'package:zajel_run/features/passenger/homepage/widgets/notifictionModel.dart';
import 'package:zajel_run/features/passenger/splash/splash.dart';
import 'package:zajel_run/features/passenger/ticket/widgets/ticetdatiels.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zajel_run/features/supervisor/supervisorHome.dart';

abstract class Approutes {
  static String kPassangerHome = '/passangerhome';
  static String kTicetdatiels = '/kTicetdatiels';
  static String kNotifictionScreen = '/KnotifictionScreen';

  static String kSinup = '/sinup';
  static String kLogin = '/Login';
  static String kForgetpassword = '/Forgetpassword';
  static String kverifyAccount = '/verifyAccount';
  static String kSupervisorHome = '/supervisorhome';
  static String kDriverHome = '/driverhome';
  static String kTripDetailsPage = '/TripDetailsPage';
  static String kResetPassword = '/ResetPassword';

  static final GoRouter routes = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const Splash()),

      // Authentication Shell
      ShellRoute(
        builder: (context, state, child) {
          print(
            '=============>AuthCubit registered: ${getIt.isRegistered<AuthCubit>()}',
          );
          return BlocProvider(create: (_) => getIt<AuthCubit>(), child: child);
        },
        routes: [
          GoRoute(path: kSinup, builder: (context, state) => const Sinup()),
          GoRoute(path: kLogin, builder: (context, state) => const LoginPage()),
          GoRoute(
            path: kForgetpassword,
            builder: (context, state) => const Forgotpassword(),
          ),
          GoRoute(
            path: kverifyAccount,
            builder: (context, state) =>
                VerifyAccount(email: state.extra as String),
          ),
          GoRoute(
            path: kResetPassword,
            builder: (context, state) => const Resetpassword(),
          ),
        ],
      ),

      // Main App
      GoRoute(path: kPassangerHome, builder: (context, state) => const App()),
      GoRoute(
        path: kDriverHome,
        builder: (context, state) => const DriverApp(),
      ),
      GoRoute(
        path: kSupervisorHome,
        builder: (context, state) => const Supervisorhome(),
      ),

      GoRoute(
        path: kNotifictionScreen,
        builder: (context, state) => NotificationsScreen(
          notifications: [
            AppNotification(
              id: 1,
              title: "الباص على وصول",
              body: 'الباص على قرب منك على مسافه 1 كيلو ميتر ',
              date: '12/11/2026',
            ),
            AppNotification(
              id: 2,
              title: "الباص على وصول",
              body: 'الباص على قرب منك على مسافه 1 كيلو ميتر ',
              date: '12/11/2026',
            ),
            AppNotification(
              id: 3,
              title: "الباص على وصول",
              body: 'الباص على قرب منك على مسافه 1 كيلو ميتر ',
              date: '12/11/2026',
            ),
          ],
        ),
      ),

      GoRoute(
        path: kTicetdatiels,
        builder: (context, state) => const Ticetdatiels(),
      ),
      GoRoute(
        path: kTripDetailsPage,
        builder: (context, state) => const TripDetailsPage(),
      ),
    ],
  );
}
