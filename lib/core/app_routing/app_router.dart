import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:loop_in/core/app_routing/Routes_names.dart';
import 'package:loop_in/core/dependency_injection/injection.dart';
import 'package:loop_in/features/auth/presentation/auth_bloc/auth_bloc.dart';
import 'package:loop_in/features/auth/presentation/screens/login.dart';
import 'package:loop_in/features/auth/presentation/screens/reset_password_screen.dart';
import 'package:loop_in/features/auth/presentation/screens/sign_up.dart';
import 'package:loop_in/features/home/home_screen.dart';
import '../../features/splash/screen/splash_screen.dart';

class AppRouter {
  static const String splash = '/';

  static const String home = '/home';
  static const String main = '/main';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String changePassword = '/change-password';
  static const String profile = '/profile';
  static const String chat = '/chat';
  static const String usersList = '/users-list';
  static const String friends = '/friends';
  static const String friendRequests = '/friend-requests';
  static const String notifications = '/notifications';



  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        name: RoutesNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: login,
        name: RoutesNames.login, 
        builder: (context, state) => BlocProvider(
    create: (context) => getIt<AuthBloc>(), 
    child: const LoginScreen()),
      ),
      GoRoute(
        path: register,
        name: RoutesNames.register, 
        builder: (context, state) => BlocProvider(
    create: (context) => getIt<AuthBloc>(), 
    child: const SignUpScreen(),
  ),
      ),

      GoRoute(
        path: forgotPassword,
        name: RoutesNames.forgotPassword,
        builder: (context, state) => BlocProvider(
          create: (context) => getIt<AuthBloc>(),
          child: const ResetPasswordScreen(),
        ),
      ),
      GoRoute(
        path: home,
        name: RoutesNames.home,
        builder: (context, state) => const HomeScreen(),
      ),
    ],
  );
}