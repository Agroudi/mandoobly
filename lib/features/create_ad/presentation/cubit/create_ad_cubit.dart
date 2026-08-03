import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum AdCategory { property, vehicle, furniture, tech, watch, collectible }

extension AdCategoryLabel on AdCategory {
  String get label => switch (this) {
        AdCategory.property => 'Property',
        AdCategory.vehicle => 'Vehicle',
        AdCategory.furniture => 'Furniture',
        AdCategory.tech => 'Tech',
        AdCategory.watch => 'Watch',
        AdCategory.collectible => 'Collectible',
      };
}

enum ScanStage { idle, scanning, complete }

/// Draft advertisement carried across the four create-ad steps.
class AdDraft extends Equatable {
  const AdDraft({
    this.category,
    this.photoPath,
    this.scanStage = ScanStage.idle,
    this.title = '',
    this.description = '',
    this.price = '',
    this.location = '',
    this.highlights = const [],
  });

  final AdCategory? category;
  final String? photoPath;
  final ScanStage scanStage;
  final String title;
  final String description;
  final String price;
  final String location;
  final List<String> highlights;

  AdDraft copyWith({
    AdCategory? category,
    String? photoPath,
    ScanStage? scanStage,
    String? title,
    String? description,
    String? price,
    String? location,
    List<String>? highlights,
  }) {
    return AdDraft(
      category: category ?? this.category,
      photoPath: photoPath ?? this.photoPath,
      scanStage: scanStage ?? this.scanStage,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      location: location ?? this.location,
      highlights: highlights ?? this.highlights,
    );
  }

  @override
  List<Object?> get props => [
        category,
        photoPath,
        scanStage,
        title,
        description,
        price,
        location,
        highlights,
      ];
}

/// Drives the AI-assisted listing composer.
class CreateAdCubit extends Cubit<AdDraft> {
  CreateAdCubit() : super(const AdDraft());

  void selectCategory(AdCategory category) =>
      emit(state.copyWith(category: category));

  void attachPhoto(String path) =>
      emit(state.copyWith(photoPath: path, scanStage: ScanStage.idle));

  /// Stands in for the vision model call that drafts listing copy.
  Future<void> runScan() async {
    emit(state.copyWith(scanStage: ScanStage.scanning));
    await Future<void>.delayed(const Duration(milliseconds: 1800));
    if (isClosed) return;

    emit(
      state.copyWith(
        scanStage: ScanStage.complete,
        title: 'Emerald Shores Villa',
        description:
            'A five-bedroom coastal sanctuary framed by mature cypress and '
            'open water. Floor-to-ceiling glazing, a heated infinity pool and '
            'a private path down to the shoreline.',
        price: r'$3,400,000',
        location: 'Malibu, California',
        highlights: const [
          '5 bedrooms · 6 bathrooms',
          'Infinity pool and spa',
          'Direct beach access',
          'Smart-home climate control',
        ],
      ),
    );
  }

  void updateTitle(String value) => emit(state.copyWith(title: value));
  void updatePrice(String value) => emit(state.copyWith(price: value));
  void updateDescription(String value) =>
      emit(state.copyWith(description: value));
}
