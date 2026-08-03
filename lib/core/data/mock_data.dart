import 'package:flutter/material.dart';

import '../models/account_models.dart';
import '../models/listing.dart';
import '../models/property.dart';
import '../models/provider_profile.dart';
import '../models/reel.dart';

/// Static sample content for the UI layer.
///
/// The copy and photography are lifted from the Figma source so the running
/// app reads as the designed product rather than filler. In production these
/// collections are replaced by repository calls.
abstract final class MockData {
  static const _img = 'assets/images';

  // ---------------------------------------------------------------- account

  static const currentUser = UserProfile(
    id: 'u_alex_sterling',
    fullName: 'Alex Sterling',
    email: 'alex.sterling@mandobly.com',
    avatarUrl: '$_img/marketplace_home_05.png',
    location: 'New York, NY',
    phone: '+1 (212) 555-0184',
    bio: 'Collector of mid-century design and coastal property. '
        'Premium member since the platform launched.',
    memberSince: 'March 2021',
    listingCount: 12,
    savedCount: 38,
    reviewCount: 47,
    rating: 4.9,
    isProvider: true,
    isVerified: true,
  );

  // -------------------------------------------------------------- home feed

  static const homeCategories = <({IconData icon, String label})>[
    (icon: Icons.apartment_rounded, label: 'Properties'),
    (icon: Icons.directions_car_filled_rounded, label: 'Luxury Cars'),
    (icon: Icons.chair_rounded, label: 'Furniture'),
    (icon: Icons.devices_rounded, label: 'Tech'),
    (icon: Icons.watch_rounded, label: 'Watches'),
    (icon: Icons.diamond_rounded, label: 'Collectibles'),
  ];

  static const promoSlides = <({String eyebrow, String title, String body})>[
    (
      eyebrow: 'Exclusive Offer',
      title: 'Elevate Your Living Standard',
      body: 'Discover curated listings from premium developers worldwide.',
    ),
    (
      eyebrow: 'Members Only',
      title: 'Private Viewings This Weekend',
      body: 'Reserve a guided tour of three newly released estates.',
    ),
    (
      eyebrow: 'New Season',
      title: 'The Autumn Design Edit',
      body: 'Hand-picked furniture from ateliers across Scandinavia.',
    ),
  ];

  static const featuredListings = <Listing>[
    Listing(
      id: 'l_emerald_shores',
      title: 'Emerald Shores Villa',
      category: 'Estate',
      price: r'$3.4M',
      imageUrl: '$_img/marketplace_home_01.png',
      kind: ListingKind.estate,
      rating: 4.9,
      location: 'Malibu, California',
      specs: {'beds': '4', 'pool': 'Yes'},
      isVerified: true,
    ),
    Listing(
      id: 'l_evision_gt',
      title: 'E-Vision GT Concept',
      category: 'Auto',
      price: r'$189,000',
      imageUrl: '$_img/marketplace_home_02.png',
      kind: ListingKind.auto,
      badge: 'New',
      location: 'Greenwich, Connecticut',
      specs: {'fuel': 'EV', 'speed': '210mph'},
      isVerified: true,
    ),
    Listing(
      id: 'l_oslo_sofa',
      title: 'Oslo Deep Velvet Sofa',
      category: 'Furniture',
      price: r'$4,250',
      imageUrl: '$_img/marketplace_home_03.png',
      kind: ListingKind.furniture,
      location: 'Brooklyn, New York',
      specs: {'made': 'Custom Made'},
    ),
    Listing(
      id: 'l_zenith_air',
      title: 'Zenith Air Pro Max',
      category: 'Audio',
      price: r'$1,199',
      imageUrl: '$_img/marketplace_home_04.png',
      kind: ListingKind.tech,
      rating: 4.7,
      location: 'San Francisco, California',
      specs: {'audio': 'Active NC'},
    ),
  ];

  // ------------------------------------------------------------ real estate

  static const luxuryCollection = <Property>[
    Property(
      id: 'p_aspen_heights',
      title: 'Aspen Heights',
      location: 'Aspen, Colorado',
      price: r'$4,250,000',
      imageUrl: '$_img/real_estate_hub_02.png',
      bedrooms: 5,
      bathrooms: 4,
      areaSqFt: 4820,
      badge: 'New Listing',
      isLuxury: true,
      rating: 4.9,
      amenities: ['Ski-in access', 'Heated garage', 'Wine cellar'],
    ),
    Property(
      id: 'p_emerald_valley',
      title: 'Emerald Valley',
      location: 'Jackson Hole, Wyoming',
      price: r'$2,890,000',
      imageUrl: '$_img/real_estate_hub_03.png',
      bedrooms: 4,
      bathrooms: 3,
      areaSqFt: 3640,
      badge: 'Verified Luxe',
      isLuxury: true,
      rating: 4.8,
      amenities: ['Private lake', 'Guest house', 'Solar array'],
    ),
    Property(
      id: 'p_mist_ridge',
      title: 'Mist Ridge',
      location: 'Carmel, California',
      price: r'$5,100,000',
      imageUrl: '$_img/real_estate_hub_04.png',
      bedrooms: 6,
      bathrooms: 5,
      areaSqFt: 6100,
      badge: 'Exclusive',
      isLuxury: true,
      rating: 5.0,
      amenities: ['Ocean frontage', 'Infinity pool', 'Staff quarters'],
    ),
  ];

  static const latestListings = <Property>[
    Property(
      id: 'p_oak_iron',
      title: 'Oak & Iron Residence',
      location: '122 Forest View Dr, Aspen',
      price: r'$1,250,000',
      imageUrl: '$_img/real_estate_hub_06.png',
      bedrooms: 3,
      bathrooms: 2,
      areaSqFt: 2450,
      status: 'Townhouse • For Sale',
      isLuxury: true,
      agentName: 'Marcus Vane',
      agentAvatar: '$_img/real_estate_hub_07.png',
      amenities: ['Radiant floors', 'Timber frame', 'Two-car garage'],
    ),
    Property(
      id: 'p_cedar_enclave',
      title: 'The Cedar Enclave',
      location: '45 Silverpine Way, Pine Hollow',
      price: r'$2,400,000',
      imageUrl: '$_img/real_estate_hub_08.png',
      bedrooms: 4,
      bathrooms: 3,
      areaSqFt: 3800,
      status: 'Detached • For Sale',
      isLuxury: true,
      agentName: 'Elena Thorne',
      agentAvatar: '$_img/real_estate_hub_09.png',
      amenities: ['Forest reserve views', 'Chef kitchen', 'Home cinema'],
    ),
  ];

  static const neighbourhoods = <String>[
    'Aspen Park',
    'Cedar Ridge',
    'Pine Hollow',
  ];

  // --------------------------------------------------------------- services

  static const serviceCategories =
      <({IconData icon, String title, int count})>[
    (icon: Icons.cleaning_services_rounded, title: 'Cleaning', count: 128),
    (icon: Icons.electrical_services_rounded, title: 'Electrician', count: 84),
    (icon: Icons.plumbing_rounded, title: 'Plumber', count: 62),
    (icon: Icons.format_paint_rounded, title: 'Painter', count: 45),
    (icon: Icons.handyman_rounded, title: 'Maintenance', count: 91),
  ];

  static const providers = <ProviderProfile>[
    ProviderProfile(
      id: 'pr_julian_sterling',
      name: 'Julian Sterling',
      profession: 'Master Electrician • 12 years',
      avatarUrl: '$_img/professional_services_01.png',
      rating: 4.9,
      reviewCount: 214,
      hourlyRate: r'$85',
      location: 'Manhattan, New York',
      bio: 'Certified for high-end residential systems, smart-home '
          'integration and estate-scale generator installations.',
      responseTime: 'Replies within 1 hour',
      jobsCompleted: 486,
      skills: ['Smart home', 'Generators', 'Lighting design'],
      isVerified: true,
      isAvailableNow: true,
    ),
    ProviderProfile(
      id: 'pr_elena_vance',
      name: 'Elena Vance',
      profession: 'Artisanal Painting • 8 years',
      avatarUrl: '$_img/professional_services_02.png',
      rating: 4.8,
      reviewCount: 163,
      hourlyRate: r'$65',
      location: 'Brooklyn, New York',
      bio: 'Specialist in lime wash, Venetian plaster and heritage '
          'restoration for listed properties.',
      responseTime: 'Replies within 2 hours',
      jobsCompleted: 302,
      skills: ['Venetian plaster', 'Lime wash', 'Restoration'],
      isVerified: true,
    ),
    ProviderProfile(
      id: 'pr_marcus_hale',
      name: 'Marcus Hale',
      profession: 'Estate Maintenance • 15 years',
      avatarUrl: '$_img/professional_services_03.png',
      rating: 4.9,
      reviewCount: 289,
      hourlyRate: r'$78',
      location: 'Westchester, New York',
      bio: 'Full-property upkeep programmes for seasonal and '
          'permanently staffed residences.',
      responseTime: 'Replies within 30 minutes',
      jobsCompleted: 612,
      skills: ['Groundskeeping', 'HVAC', 'Pool systems'],
      isVerified: true,
      isAvailableNow: true,
    ),
    ProviderProfile(
      id: 'pr_sofia_reyes',
      name: 'Sofia Reyes',
      profession: 'Interior Detailing • 6 years',
      avatarUrl: '$_img/professional_services_04.png',
      rating: 4.7,
      reviewCount: 118,
      hourlyRate: r'$58',
      location: 'Jersey City, New Jersey',
      bio: 'Deep-clean and preservation service for designer furniture, '
          'stone surfaces and gallery walls.',
      responseTime: 'Replies within 3 hours',
      jobsCompleted: 241,
      skills: ['Stone care', 'Textile care', 'Art handling'],
      isVerified: true,
    ),
  ];

  // ------------------------------------------------------------------ reels

  static const reels = <Reel>[
    Reel(
      id: 'r_forest_sanctuary',
      authorName: 'Alex Sterling',
      authorAvatar: '$_img/mandobly_reels_02.png',
      caption: 'Experience the pinnacle of organic luxury in this 5-bedroom '
          'sanctuary hidden inside the forest reserve.',
      thumbnailUrl: '$_img/mandobly_reels_01.png',
      likes: '1.2k',
      comments: '84',
      shares: 'Share',
      productTitle: 'Forest Sanctuary Estate',
      productPrice: r'$4,800,000',
      ctaLabel: 'Visit Advertisement',
      soundtrack: 'Ambient Woodland — Mandobly Sound',
      tags: ['#estate', '#architecture'],
      isAuthorVerified: true,
    ),
    Reel(
      id: 'r_emerald_view',
      authorName: 'Elite Curations',
      authorAvatar: '$_img/mandobly_reels_04.png',
      caption: "A rare opportunity to own the 'Emerald View' Penthouse. "
          'Urban living meets architectural restraint.',
      thumbnailUrl: '$_img/mandobly_reels_03.png',
      likes: '4.8k',
      comments: '215',
      shares: 'Share',
      productTitle: 'Emerald View Penthouse',
      productPrice: r'$7,250,000',
      ctaLabel: 'View Details',
      soundtrack: 'City Nocturne — Mandobly Sound',
      tags: ['#penthouse', '#skyline'],
      isAuthorVerified: true,
    ),
  ];

  // ----------------------------------------------------------------- orders

  static const orders = <OrderSummary>[
    OrderSummary(
      id: 'o_9241',
      reference: 'MND-9241',
      title: 'Oslo Deep Velvet Sofa',
      subtitle: 'Nordic Atelier',
      amount: r'$4,250',
      date: '28 July 2026',
      imageUrl: '$_img/marketplace_home_03.png',
      status: OrderStatus.inProgress,
      timeline: [
        'Order placed · 28 Jul',
        'Payment confirmed · 28 Jul',
        'In production · 30 Jul',
      ],
    ),
    OrderSummary(
      id: 'o_9187',
      reference: 'MND-9187',
      title: 'Zenith Air Pro Max',
      subtitle: 'Zenith Audio',
      amount: r'$1,199',
      date: '14 July 2026',
      imageUrl: '$_img/marketplace_home_04.png',
      status: OrderStatus.completed,
      timeline: [
        'Order placed · 14 Jul',
        'Shipped · 15 Jul',
        'Delivered · 17 Jul',
      ],
    ),
    OrderSummary(
      id: 'o_9102',
      reference: 'MND-9102',
      title: 'E-Vision GT Concept — Deposit',
      subtitle: 'Vance Motorworks',
      amount: r'$18,900',
      date: '2 July 2026',
      imageUrl: '$_img/marketplace_home_02.png',
      status: OrderStatus.confirmed,
      timeline: ['Deposit received · 2 Jul', 'Build slot reserved · 5 Jul'],
    ),
  ];

  static const bookings = <BookingSummary>[
    BookingSummary(
      id: 'b_5512',
      serviceName: 'Smart lighting installation',
      providerName: 'Julian Sterling',
      providerAvatar: '$_img/professional_services_01.png',
      scheduledFor: 'Tomorrow · 09:00 – 13:00',
      amount: r'$340',
      status: OrderStatus.confirmed,
      address: '122 Forest View Dr, Aspen',
      duration: '4 hours',
    ),
    BookingSummary(
      id: 'b_5498',
      serviceName: 'Venetian plaster — feature wall',
      providerName: 'Elena Vance',
      providerAvatar: '$_img/professional_services_02.png',
      scheduledFor: 'Fri 7 Aug · 10:00 – 16:00',
      amount: r'$520',
      status: OrderStatus.pending,
      address: '45 Silverpine Way, Pine Hollow',
      duration: '6 hours',
    ),
    BookingSummary(
      id: 'b_5401',
      serviceName: 'Seasonal estate maintenance',
      providerName: 'Marcus Hale',
      providerAvatar: '$_img/professional_services_03.png',
      scheduledFor: '18 June 2026 · Completed',
      amount: r'$1,150',
      status: OrderStatus.completed,
      address: 'Westchester Estate',
      duration: 'Full day',
    ),
  ];

  // ----------------------------------------------------------------- wallet

  static const transactions = <WalletTransaction>[
    WalletTransaction(
      id: 't_8801',
      title: 'Smart lighting installation',
      subtitle: 'Julian Sterling',
      amount: r'$340.00',
      date: '2 Aug',
      kind: TransactionKind.payment,
    ),
    WalletTransaction(
      id: 't_8794',
      title: 'Listing commission',
      subtitle: 'Oslo Deep Velvet Sofa',
      amount: r'$212.50',
      date: '31 Jul',
      kind: TransactionKind.payout,
      isSettled: false,
    ),
    WalletTransaction(
      id: 't_8776',
      title: 'Wallet top-up',
      subtitle: 'Visa •• 4417',
      amount: r'$2,000.00',
      date: '28 Jul',
      kind: TransactionKind.topUp,
    ),
    WalletTransaction(
      id: 't_8752',
      title: 'Cancelled booking refund',
      subtitle: 'Sofia Reyes',
      amount: r'$180.00',
      date: '21 Jul',
      kind: TransactionKind.refund,
    ),
  ];

  static const paymentMethods = <PaymentMethod>[
    PaymentMethod(
      id: 'pm_visa',
      label: 'Visa',
      detail: 'Ending 4417 · Expires 09/28',
      brand: 'visa',
      isDefault: true,
    ),
    PaymentMethod(
      id: 'pm_mastercard',
      label: 'Mastercard',
      detail: 'Ending 8820 · Expires 02/27',
      brand: 'mastercard',
    ),
    PaymentMethod(
      id: 'pm_bank',
      label: 'Chase Private Client',
      detail: 'Account ending 3391',
      brand: 'bank',
    ),
  ];

  // ---------------------------------------------------------- notifications

  static const notifications = <AppNotification>[
    AppNotification(
      id: 'n_1',
      title: 'Julian Sterling confirmed your booking',
      body: 'Smart lighting installation is scheduled for tomorrow at 09:00.',
      time: '12 minutes ago',
      category: 'Bookings',
      isUnread: true,
    ),
    AppNotification(
      id: 'n_2',
      title: 'Price drop on a saved listing',
      body: 'Emerald Valley is now \$2,890,000 — reduced by \$160,000.',
      time: '2 hours ago',
      category: 'Listings',
      isUnread: true,
    ),
    AppNotification(
      id: 'n_3',
      title: 'Your listing passed verification',
      body: 'Oslo Deep Velvet Sofa is now live with a verified badge.',
      time: 'Yesterday',
      category: 'Listings',
    ),
    AppNotification(
      id: 'n_4',
      title: 'Payout on the way',
      body: r'$212.50 will arrive in your account within two business days.',
      time: '31 July',
      category: 'Wallet',
    ),
  ];

  // ------------------------------------------------------------- onboarding

  static const onboardingSlides =
      <({String eyebrow, String title, String body, String image})>[
    (
      eyebrow: 'Powered by AI',
      title: 'Discover Excellence',
      body: 'AI-powered marketplace for premium properties, cars, and '
          'services. Experience the future of curated luxury.',
      image: '$_img/onboarding_discover_01.png',
    ),
    (
      eyebrow: 'AI Advertisement',
      title: 'Sell Smarter with Artificial Intelligence',
      body: 'Scan, generate, and publish in seconds. Zero typing, maximum '
          'impact for your luxury listings.',
      image: '$_img/onboarding_ai_selling_01.png',
    ),
    (
      eyebrow: 'Coming Soon: Reels',
      title: 'Mandobly Reels',
      body: 'Experience listings through immersive vertical video. Like, '
          'share, and chat instantly with agents from within the feed.',
      image: '$_img/onboarding_reels_01.png',
    ),
  ];
}
