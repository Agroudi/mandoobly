import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../features/account/presentation/screens/edit_profile_screen.dart';
import '../features/account/presentation/screens/my_listings_screen.dart';
import '../features/account/presentation/screens/my_profile_screen.dart';
import '../features/account/presentation/screens/public_profile_screen.dart';
import '../features/account/presentation/screens/saved_screen.dart';
import '../features/auth/presentation/screens/forgot_password_screen.dart';
import '../features/auth/presentation/screens/otp_screen.dart';
import '../features/auth/presentation/screens/sign_in_screen.dart';
import '../features/auth/presentation/screens/sign_up_screen.dart';
import '../features/auth/presentation/screens/splash_screen.dart';
import '../features/auth/presentation/screens/welcome_screen.dart';
import '../features/create_ad/presentation/cubit/create_ad_cubit.dart';
import '../features/create_ad/presentation/screens/create_ad_preview_screen.dart';
import '../features/create_ad/presentation/screens/create_ad_scan_screen.dart';
import '../features/create_ad/presentation/screens/create_ad_selection_screen.dart';
import '../features/create_ad/presentation/screens/create_ad_success_screen.dart';
import '../features/home/presentation/screens/home_screen.dart';
import '../features/home/presentation/screens/listing_detail_screen.dart';
import '../features/home/presentation/screens/search_screen.dart';
import '../features/messaging/presentation/screens/chat_list_screen.dart';
import '../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../features/orders/presentation/screens/bookings_screen.dart';
import '../features/orders/presentation/screens/order_detail_screen.dart';
import '../features/orders/presentation/screens/orders_screen.dart';
import '../features/provider/presentation/screens/become_provider_screen.dart';
import '../features/provider/presentation/screens/provider_application_screen.dart';
import '../features/provider/presentation/screens/provider_availability_screen.dart';
import '../features/provider/presentation/screens/provider_bookings_screen.dart';
import '../features/provider/presentation/screens/provider_dashboard_screen.dart';
import '../features/provider/presentation/screens/provider_portfolio_screen.dart';
import '../features/real_estate/presentation/screens/property_detail_screen.dart';
import '../features/real_estate/presentation/screens/real_estate_screen.dart';
import '../features/reels/presentation/screens/reels_screen.dart';
import '../features/services/presentation/screens/provider_detail_screen.dart';
import '../features/services/presentation/screens/services_screen.dart';
import '../features/settings/presentation/screens/help_support_screen.dart';
import '../features/settings/presentation/screens/language_region_screen.dart';
import '../features/settings/presentation/screens/notification_preferences_screen.dart';
import '../features/settings/presentation/screens/notifications_screen.dart';
import '../features/settings/presentation/screens/privacy_security_screen.dart';
import '../features/settings/presentation/screens/settings_screen.dart';
import '../features/wallet/presentation/screens/payment_methods_screen.dart';
import '../features/wallet/presentation/screens/transactions_screen.dart';
import '../features/wallet/presentation/screens/wallet_screen.dart';
import '../features/wallet/presentation/screens/withdraw_screen.dart';
import '../theme/forest_theme.dart';
import 'app_routes.dart';
import 'shell_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

/// Application route table.
///
/// A [StatefulShellRoute] gives each bottom-navigation destination its own
/// navigator, so tab state survives switching. Everything under `/account`
/// is nested beneath a single parent route and pushed over the shell.
GoRouter createRouter() {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),

      // ------------------------------------------------------------- auth
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.signIn,
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: AppRoutes.signUp,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: AppRoutes.otp,
        builder: (context, state) => const OtpScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      // ------------------------------------------- primary shell (bottom nav)
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            ShellScreen(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.realEstate,
                builder: (context, state) => const RealEstateScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.chat,
                builder: (context, state) => const ChatListScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.services,
                builder: (context, state) => const ServicesScreen(),
              ),
            ],
          ),
        ],
      ),

      // ------------------------------------------------ discovery & details
      GoRoute(
        path: AppRoutes.reels,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) => const ReelsScreen(),
      ),
      GoRoute(
        path: AppRoutes.search,
        builder: (context, state) => const SearchScreen(),
      ),
      GoRoute(
        path: AppRoutes.listingDetailPath,
        builder: (context, state) => ListingDetailScreen(
          listingId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.propertyDetailPath,
        builder: (context, state) => PropertyDetailScreen(
          propertyId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.providerDetailPath,
        builder: (context, state) => ProviderDetailScreen(
          providerId: state.pathParameters['id']!,
        ),
      ),

      // ------------------------------------------------------- create an ad
      // The four steps share one cubit so the draft survives navigation.
      ShellRoute(
        builder: (context, state, child) => BlocProvider(
          create: (_) => CreateAdCubit(),
          child: child,
        ),
        routes: [
          GoRoute(
            path: AppRoutes.createAd,
            builder: (context, state) => const CreateAdSelectionScreen(),
            routes: [
              GoRoute(
                path: 'scan',
                builder: (context, state) => const CreateAdScanScreen(),
              ),
              GoRoute(
                path: 'preview',
                builder: (context, state) => const CreateAdPreviewScreen(),
              ),
              GoRoute(
                path: 'success',
                builder: (context, state) => const CreateAdSuccessScreen(),
              ),
            ],
          ),
        ],
      ),

      // ---------------------------------------------- account (/account/*)
      GoRoute(
        path: AppRoutes.account,
        redirect: (context, state) =>
            state.fullPath == AppRoutes.account ? AppRoutes.profile : null,
        routes: [
          // Profile
          GoRoute(
            path: 'profile',
            builder: (context, state) => const MyProfileScreen(),
            routes: [
              GoRoute(
                path: 'edit',
                builder: (context, state) => const EditProfileScreen(),
              ),
            ],
          ),
          GoRoute(
            path: 'public/:id',
            builder: (context, state) => PublicProfileScreen(
              userId: state.pathParameters['id']!,
            ),
          ),
          GoRoute(
            path: 'listings',
            builder: (context, state) => const MyListingsScreen(),
          ),
          GoRoute(
            path: 'saved',
            builder: (context, state) => const SavedScreen(),
          ),

          // Provider
          GoRoute(
            path: 'provider/join',
            builder: (context, state) => const BecomeProviderScreen(),
          ),
          GoRoute(
            path: 'provider/application',
            builder: (context, state) => const ProviderApplicationScreen(),
          ),
          GoRoute(
            path: 'provider/dashboard',
            builder: (context, state) => const ProviderDashboardScreen(),
          ),
          GoRoute(
            path: 'provider/bookings',
            builder: (context, state) => const ProviderBookingsScreen(),
          ),
          GoRoute(
            path: 'provider/portfolio',
            builder: (context, state) => const ProviderPortfolioScreen(),
          ),
          GoRoute(
            path: 'provider/availability',
            builder: (context, state) => const ProviderAvailabilityScreen(),
          ),

          // Wallet
          GoRoute(
            path: 'wallet',
            builder: (context, state) => const WalletScreen(),
            routes: [
              GoRoute(
                path: 'payment-methods',
                builder: (context, state) => const PaymentMethodsScreen(),
              ),
              GoRoute(
                path: 'transactions',
                builder: (context, state) => const TransactionsScreen(),
              ),
              GoRoute(
                path: 'withdraw',
                builder: (context, state) => const WithdrawScreen(),
              ),
            ],
          ),

          // Orders
          GoRoute(
            path: 'orders',
            builder: (context, state) => const OrdersScreen(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) => OrderDetailScreen(
                  orderId: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: 'bookings',
            builder: (context, state) => const BookingsScreen(),
          ),

          // Settings
          GoRoute(
            path: 'notifications',
            builder: (context, state) => const NotificationsScreen(),
          ),
          GoRoute(
            path: 'settings',
            builder: (context, state) => const SettingsScreen(),
            routes: [
              GoRoute(
                path: 'notification-preferences',
                builder: (context, state) =>
                    const NotificationPreferencesScreen(),
              ),
              GoRoute(
                path: 'language',
                builder: (context, state) => const LanguageRegionScreen(),
              ),
              GoRoute(
                path: 'privacy',
                builder: (context, state) => const PrivacySecurityScreen(),
              ),
              GoRoute(
                path: 'help',
                builder: (context, state) => const HelpSupportScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      backgroundColor: ForestColors.background,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(ForestSpacing.section),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.explore_off_outlined,
                    size: 48, color: ForestColors.mutedGrey),
                const SizedBox(height: ForestSpacing.lg),
                Text(
                  'Page not found',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: ForestSpacing.sm),
                Text(
                  state.uri.toString(),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: ForestSpacing.xl),
                FilledButton(
                  onPressed: () => context.go(AppRoutes.home),
                  child: const Text('Back to home'),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
