import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:todo_list_app/views/home_page.dart';
import 'package:todo_list_app/views/login_screen.dart';
import 'package:todo_list_app/views/register_screen.dart';

final GoRouter myRouter = GoRouter(
  initialLocation: '/login',
  redirect: (context, state) {
    final bool loggedIn = FirebaseAuth.instance.currentUser != null;
    final bool isLoggingIn = state.matchedLocation == '/login';
    final bool isRegistering = state.matchedLocation == '/register';

    // If not logged in and NOT trying to register, force to login
    if (!loggedIn && !isRegistering) {
      return '/login';
    }

    // If logged in and on login/register, go home
    if (loggedIn && (isLoggingIn || isRegistering)) {
      return '/home';
    }

    return null;
  },
  routes: [
    GoRoute(path: '/home', builder: (context, state) => const HomePage()),
    GoRoute(path: '/login', builder: (context, state) => const LogInScreen()),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterUser(),
    ),
  ],
);
