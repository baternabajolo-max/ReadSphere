import 'package:go_router/go_router.dart';
import '../screens/splash_screen.dart';
import '../screens/signin_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/home_screen.dart';
import '../screens/book_details_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/shelf_screen.dart';
import '../screens/recommend_book_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/my_shelf_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/signin',
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/book-details',
        builder: (context, state) => const BookDetailsScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/shelf',
        builder: (context, state) => const ShelfScreen(),
      ),
      GoRoute(
        path: '/my-shelf',
        builder: (context, state) => const MyShelfScreen(),
      ),
      GoRoute(
        path: '/recommend-book',
        builder: (context, state) => const RecommendBookScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}
