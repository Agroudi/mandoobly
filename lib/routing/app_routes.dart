/// Centralised route paths and names.
///
/// Keeping these as constants means screens never hard-code a string and the
/// nested `/account/*` subtree stays consistent with the router definition.
abstract final class AppRoutes {
  // Onboarding / auth
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const welcome = '/welcome';
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const otp = '/otp';
  static const forgotPassword = '/forgot-password';

  // Shell destinations
  static const home = '/home';
  static const realEstate = '/real-estate';
  static const chat = '/chat';
  static const services = '/services';

  // Detail + discovery
  static const reels = '/reels';
  static const search = '/search';
  static String listingDetail(String id) => '/listing/$id';
  static String propertyDetail(String id) => '/property/$id';
  static String providerDetail(String id) => '/provider/$id';
  static const listingDetailPath = '/listing/:id';
  static const propertyDetailPath = '/property/:id';
  static const providerDetailPath = '/provider/:id';

  // Create-ad flow
  static const createAd = '/create';
  static const createAdScan = '/create/scan';
  static const createAdPreview = '/create/preview';
  static const createAdSuccess = '/create/success';

  // Account — profile
  static const account = '/account';
  static const profile = '/account/profile';
  static const editProfile = '/account/profile/edit';
  static const myListings = '/account/listings';
  static const saved = '/account/saved';
  static String publicProfile(String id) => '/account/public/$id';
  static const publicProfilePath = '/account/public/:id';

  // Account — provider
  static const becomeProvider = '/account/provider/join';
  static const providerApplication = '/account/provider/application';
  static const providerDashboard = '/account/provider/dashboard';
  static const providerBookings = '/account/provider/bookings';
  static const providerPortfolio = '/account/provider/portfolio';
  static const providerAvailability = '/account/provider/availability';

  // Account — wallet
  static const wallet = '/account/wallet';
  static const paymentMethods = '/account/wallet/payment-methods';
  static const transactions = '/account/wallet/transactions';
  static const withdraw = '/account/wallet/withdraw';

  // Account — orders
  static const orders = '/account/orders';
  static const bookings = '/account/bookings';
  static String orderDetail(String id) => '/account/orders/$id';
  static const orderDetailPath = '/account/orders/:id';

  // Account — settings
  static const settings = '/account/settings';
  static const notifications = '/account/notifications';
  static const notificationPreferences =
      '/account/settings/notification-preferences';
  static const languageRegion = '/account/settings/language';
  static const privacySecurity = '/account/settings/privacy';
  static const helpSupport = '/account/settings/help';
}
