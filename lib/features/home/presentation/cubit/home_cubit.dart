import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/data/mock_data.dart';
import '../../../../core/models/listing.dart';
import '../../../../core/state/view_state.dart';

class HomeFeed {
  const HomeFeed({required this.listings, this.savedIds = const {}});

  final List<Listing> listings;
  final Set<String> savedIds;

  HomeFeed copyWith({List<Listing>? listings, Set<String>? savedIds}) =>
      HomeFeed(
        listings: listings ?? this.listings,
        savedIds: savedIds ?? this.savedIds,
      );
}

/// View model for the marketplace home feed.
class HomeCubit extends Cubit<ViewState<HomeFeed>> {
  HomeCubit() : super(const ViewState<HomeFeed>());

  /// Simulates the repository round-trip so skeleton states are exercised.
  Future<void> load() async {
    emit(state.copyWith(status: ViewStatus.loading));
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (isClosed) return;
    emit(
      ViewState<HomeFeed>(
        status: ViewStatus.success,
        data: const HomeFeed(listings: MockData.featuredListings),
      ),
    );
  }

  void toggleSaved(String listingId) {
    final feed = state.data;
    if (feed == null) return;

    final saved = Set<String>.from(feed.savedIds);
    if (!saved.remove(listingId)) saved.add(listingId);

    emit(state.copyWith(data: feed.copyWith(savedIds: saved)));
  }
}
