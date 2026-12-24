import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers/auth_provider.dart';
import '../../core/widgets/main_shell_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/outfit/presentation/screens/outfit_history_screen.dart';
import '../../features/outfit/presentation/screens/outfit_result_screen.dart';
import '../../features/outfit/presentation/screens/outfit_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/social/presentation/screens/social_feed_screen.dart';
import '../../features/wardrobe/presentation/screens/add_clothing_item_screen.dart';
import '../../features/wardrobe/presentation/screens/edit_clothing_item_screen.dart';
import '../../features/wardrobe/presentation/screens/wardrobe_screen.dart';
import '../../shared/models/outfit_model.dart';

// ── Route İsimleri ───────────────────────────────────
abstract final class AppRoutes {
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';

  // Shell
  static const home = '/home';
  static const dashboard = '/home/dashboard';
  static const wardrobe = '/home/wardrobe';
  static const outfit = '/home/outfit';
  static const social = '/home/social';
  static const profile = '/home/profile';

  // Wardrobe
  static const addClothingItem = '/wardrobe/add';
  static const editClothingItem = '/wardrobe/edit/:itemId';

  // Outfit
  static const outfitResult = '/outfit/result';
  static const outfitHistory = '/outfit/history';

  static String editClothingItemPath(String id) => '/wardrobe/edit/$id';
}

// ── Public Route'lar (auth gerektirmez) ──────────────
const _publicRoutes = {
  AppRoutes.splash,
  AppRoutes.onboarding,
  AppRoutes.login,
  AppRoutes.register,
  AppRoutes.forgotPassword,
};

// ── Router Provider ──────────────────────────────────
final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(currentUserProvider);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    redirect: (BuildContext context, GoRouterState state) {
      final location = state.matchedLocation;
      final isPublic = _publicRoutes.any((r) => location.startsWith(r));

      final isAuthenticated = authState.when(
        data: (user) => user != null,
        loading: () => null,
        error: (_, __) => false,
      );

      if (isAuthenticated == null) return null;
      if (!isAuthenticated && !isPublic) return AppRoutes.login;
      if (isAuthenticated && location == AppRoutes.login) {
        return AppRoutes.dashboard;
      }
      return null;
    },
    routes: [
      // ── Public ─────────────────────────────────
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        name: 'forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      // ── Shell (Bottom Nav) ──────────────────────
      ShellRoute(
        builder: (context, state, child) => MainShellScreen(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.dashboard,
            name: 'dashboard',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: AppRoutes.wardrobe,
            name: 'wardrobe',
            builder: (context, state) => const WardrobeScreen(),
          ),
          GoRoute(
            path: AppRoutes.outfit,
            name: 'outfit',
            builder: (context, state) => const OutfitScreen(),
          ),
          GoRoute(
            path: AppRoutes.social,
            name: 'social',
            builder: (context, state) => const SocialFeedScreen(),
          ),
          GoRoute(
            path: AppRoutes.profile,
            name: 'profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),

      // ── Wardrobe Sub-routes ─────────────────────
      GoRoute(
        path: AppRoutes.addClothingItem,
        name: 'add-clothing-item',
        builder: (context, state) => const AddClothingItemScreen(),
      ),
      GoRoute(
        path: AppRoutes.editClothingItem,
        name: 'edit-clothing-item',
        builder: (context, state) {
          final itemId = state.pathParameters['itemId']!;
          return EditClothingItemScreen(itemId: itemId);
        },
      ),

      // ── Outfit Sub-routes ───────────────────────
      GoRoute(
        path: AppRoutes.outfitResult,
        name: 'outfit-result',
        builder: (context, state) {
          final outfit = state.extra as OutfitModel;
          return OutfitResultScreen(outfit: outfit);
        },
      ),
      GoRoute(
        path: AppRoutes.outfitHistory,
        name: 'outfit-history',
        builder: (context, state) => const OutfitHistoryScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              'Sayfa bulunamadı',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(AppRoutes.dashboard),
              child: const Text('Ana Sayfaya Dön'),
            ),
          ],
        ),
      ),
    ),
  );
});
