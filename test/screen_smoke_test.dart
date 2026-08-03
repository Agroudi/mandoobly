import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mandobly/features/account/presentation/screens/edit_profile_screen.dart';
import 'package:mandobly/features/account/presentation/screens/my_listings_screen.dart';
import 'package:mandobly/features/account/presentation/screens/my_profile_screen.dart';
import 'package:mandobly/features/account/presentation/screens/public_profile_screen.dart';
import 'package:mandobly/features/account/presentation/screens/saved_screen.dart';
import 'package:mandobly/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:mandobly/features/auth/presentation/screens/otp_screen.dart';
import 'package:mandobly/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:mandobly/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:mandobly/features/auth/presentation/screens/welcome_screen.dart';
import 'package:mandobly/features/create_ad/presentation/cubit/create_ad_cubit.dart';
import 'package:mandobly/features/create_ad/presentation/screens/create_ad_preview_screen.dart';
import 'package:mandobly/features/create_ad/presentation/screens/create_ad_scan_screen.dart';
import 'package:mandobly/features/create_ad/presentation/screens/create_ad_selection_screen.dart';
import 'package:mandobly/features/create_ad/presentation/screens/create_ad_success_screen.dart';
import 'package:mandobly/features/home/presentation/screens/home_screen.dart';
import 'package:mandobly/features/home/presentation/screens/listing_detail_screen.dart';
import 'package:mandobly/features/home/presentation/screens/search_screen.dart';
import 'package:mandobly/features/messaging/presentation/screens/chat_list_screen.dart';
import 'package:mandobly/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:mandobly/features/orders/presentation/screens/bookings_screen.dart';
import 'package:mandobly/features/orders/presentation/screens/order_detail_screen.dart';
import 'package:mandobly/features/orders/presentation/screens/orders_screen.dart';
import 'package:mandobly/features/provider/presentation/screens/become_provider_screen.dart';
import 'package:mandobly/features/provider/presentation/screens/provider_application_screen.dart';
import 'package:mandobly/features/provider/presentation/screens/provider_availability_screen.dart';
import 'package:mandobly/features/provider/presentation/screens/provider_bookings_screen.dart';
import 'package:mandobly/features/provider/presentation/screens/provider_dashboard_screen.dart';
import 'package:mandobly/features/provider/presentation/screens/provider_portfolio_screen.dart';
import 'package:mandobly/features/real_estate/presentation/screens/property_detail_screen.dart';
import 'package:mandobly/features/real_estate/presentation/screens/real_estate_screen.dart';
import 'package:mandobly/features/reels/presentation/screens/reels_screen.dart';
import 'package:mandobly/features/services/presentation/screens/provider_detail_screen.dart';
import 'package:mandobly/features/services/presentation/screens/services_screen.dart';
import 'package:mandobly/features/settings/presentation/screens/help_support_screen.dart';
import 'package:mandobly/features/settings/presentation/screens/language_region_screen.dart';
import 'package:mandobly/features/settings/presentation/screens/notification_preferences_screen.dart';
import 'package:mandobly/features/settings/presentation/screens/notifications_screen.dart';
import 'package:mandobly/features/settings/presentation/screens/privacy_security_screen.dart';
import 'package:mandobly/features/settings/presentation/screens/settings_screen.dart';
import 'package:mandobly/features/wallet/presentation/screens/payment_methods_screen.dart';
import 'package:mandobly/features/wallet/presentation/screens/transactions_screen.dart';
import 'package:mandobly/features/wallet/presentation/screens/wallet_screen.dart';
import 'package:mandobly/features/wallet/presentation/screens/withdraw_screen.dart';
import 'package:mandobly/theme/forest_theme.dart';

/// Every screen, keyed by name, wrapped in whatever providers it needs.
///
/// Screens that navigate via GoRouter still build fine here — only tapping
/// would need a router, and these tests assert on layout, not navigation.
final _screens = <String, Widget Function()>{
  // Onboarding & auth
  'Onboarding': () => const OnboardingScreen(),
  'Welcome': () => const WelcomeScreen(),
  'SignIn': () => const SignInScreen(),
  'SignUp': () => const SignUpScreen(),
  'OTP': () => const OtpScreen(),
  'ForgotPassword': () => const ForgotPasswordScreen(),

  // Main
  'Home': () => const HomeScreen(),
  'RealEstate': () => const RealEstateScreen(),
  'Services': () => const ServicesScreen(),
  'Chat': () => const ChatListScreen(),
  'Reels': () => const ReelsScreen(),
  'Search': () => const SearchScreen(),
  'ListingDetail': () => const ListingDetailScreen(listingId: 'l_emerald_shores'),
  'PropertyDetail': () => const PropertyDetailScreen(propertyId: 'p_oak_iron'),
  'ProviderDetail': () =>
      const ProviderDetailScreen(providerId: 'pr_julian_sterling'),

  // Create ad — these read a CreateAdCubit from the tree.
  'CreateAdSelection': () => _withCreateAd(const CreateAdSelectionScreen()),
  'CreateAdScan': () => _withCreateAd(const CreateAdScanScreen()),
  'CreateAdPreview': () => _withCreateAd(const CreateAdPreviewScreen()),
  'CreateAdSuccess': () => _withCreateAd(const CreateAdSuccessScreen()),

  // Account — profile
  'MyProfile': () => const MyProfileScreen(),
  'EditProfile': () => const EditProfileScreen(),
  'PublicProfile': () => const PublicProfileScreen(userId: 'u_alex_sterling'),
  'MyListings': () => const MyListingsScreen(),
  'Saved': () => const SavedScreen(),

  // Account — provider
  'BecomeProvider': () => const BecomeProviderScreen(),
  'ProviderApplication': () => const ProviderApplicationScreen(),
  'ProviderDashboard': () => const ProviderDashboardScreen(),
  'ProviderBookings': () => const ProviderBookingsScreen(),
  'ProviderPortfolio': () => const ProviderPortfolioScreen(),
  'ProviderAvailability': () => const ProviderAvailabilityScreen(),

  // Account — wallet
  'Wallet': () => const WalletScreen(),
  'PaymentMethods': () => const PaymentMethodsScreen(),
  'Transactions': () => const TransactionsScreen(),
  'Withdraw': () => const WithdrawScreen(),

  // Account — orders
  'Orders': () => const OrdersScreen(),
  'OrderDetail': () => const OrderDetailScreen(orderId: 'o_9241'),
  'Bookings': () => const BookingsScreen(),

  // Account — settings
  'Settings': () => const SettingsScreen(),
  'Notifications': () => const NotificationsScreen(),
  'NotificationPreferences': () => const NotificationPreferencesScreen(),
  'LanguageRegion': () => const LanguageRegionScreen(),
  'PrivacySecurity': () => const PrivacySecurityScreen(),
  'HelpSupport': () => const HelpSupportScreen(),
};

Widget _withCreateAd(Widget child) => BlocProvider(
      create: (_) => CreateAdCubit(),
      child: child,
    );

/// Pumps [screen] at [size] and fails on any framework error, which is how
/// `RenderFlex overflowed` and unbounded-constraint faults surface in tests.
Future<void> _pumpScreen(
  WidgetTester tester,
  Widget screen,
  Size size,
) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  final errors = <FlutterErrorDetails>[];
  final previous = FlutterError.onError;
  FlutterError.onError = errors.add;

  try {
    await tester.pumpWidget(
      MaterialApp(theme: ForestTheme.light, home: screen),
    );
    // Settle the mock repository delays and entrance animations.
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pump(const Duration(milliseconds: 700));
  } finally {
    FlutterError.onError = previous;
  }

  if (errors.isNotEmpty) {
    // Include the full details so the offending widget is named in the report.
    fail(errors.map((e) => e.toString()).join('\n---\n'));
  }
}

void main() {
  group('renders without layout errors at 390x844 (iPhone-class)', () {
    for (final entry in _screens.entries) {
      testWidgets(entry.key, (tester) async {
        await _pumpScreen(tester, entry.value(), const Size(390, 844));
      });
    }
  });

  group('renders without layout errors at 320x640 (small phone)', () {
    for (final entry in _screens.entries) {
      testWidgets(entry.key, (tester) async {
        await _pumpScreen(tester, entry.value(), const Size(320, 640));
      });
    }
  });

  group('renders without layout errors at 834x1112 (tablet)', () {
    for (final entry in _screens.entries) {
      testWidgets(entry.key, (tester) async {
        await _pumpScreen(tester, entry.value(), const Size(834, 1112));
      });
    }
  });
}
