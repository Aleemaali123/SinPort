import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/dummy/dummy_data.dart';
import '../../../data/models/models.dart';
import '../../widgets/common/common_widgets.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  PlaceCategory? _selectedCategory;
  int _activeSection = 0; // 0=Explore, 1=Hotels, 2=Transfer, 3=Car Rental

  List<AirportPlace> get _filteredPlaces {
    if (_selectedCategory == null) return DummyData.places;
    return DummyData.places
        .where((p) => p.type == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _ServicesAppBar(),
          SliverPadding(
            padding:
                const EdgeInsets.fromLTRB(20, 8, 20, 8),
            sliver: SliverToBoxAdapter(child: _SectionTabs(
              selected: _activeSection,
              onSelect: (i) => setState(() => _activeSection = i),
            )),
          ),
          if (_activeSection == 0) ...[
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              sliver: SliverToBoxAdapter(
                child: _CategoryFilter(
                  selected: _selectedCategory,
                  onSelect: (c) =>
                      setState(() => _selectedCategory = c),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (_, i) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _PlaceListCard(place: _filteredPlaces[i]),
                  ),
                  childCount: _filteredPlaces.length,
                ),
              ),
            ),
          ],
          if (_activeSection == 1)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (_, i) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _BookingCard(option: DummyData.hotels[i]),
                  ),
                  childCount: DummyData.hotels.length,
                ),
              ),
            ),
          if (_activeSection == 2)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (_, i) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _BookingCard(option: DummyData.transfers[i]),
                  ),
                  childCount: DummyData.transfers.length,
                ),
              ),
            ),
          if (_activeSection == 3)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (_, i) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _BookingCard(option: DummyData.carRentals[i]),
                  ),
                  childCount: DummyData.carRentals.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ─── APP BAR ────────────────────────────────────────────────────

class _ServicesAppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: AppColors.bg,
      pinned: true,
      expandedHeight: 140,
      collapsedHeight: 72,
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.pin,
        background: Container(
          padding: EdgeInsets.fromLTRB(
              20, MediaQuery.of(context).padding.top + 16, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Explore', style: AppTextStyles.heading1),
              const SizedBox(height: 4),
              Text(
                'Find services around the airport',
                style: AppTextStyles.bodySmall,
              ),
            ],
          ),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(64),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          child: AppSearchBar(hint: 'Search restaurants, shops...'),
        ),
      ),
    );
  }
}

// ─── SECTION TABS ────────────────────────────────────────────────

class _SectionTabs extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onSelect;

  const _SectionTabs({required this.selected, required this.onSelect});

  static const _tabs = [
    ('🗺️', 'Explore'),
    ('🏨', 'Hotels'),
    ('🚗', 'Transfer'),
    ('🚘', 'Car Rental'),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: List.generate(_tabs.length, (i) {
          final isSelected = i == selected;
          return GestureDetector(
            onTap: () => onSelect(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.surfaceElevated,
                borderRadius: BorderRadius.circular(AppRadius.pill),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.cardBorder,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.35),
                          blurRadius: 12,
                        ),
                      ]
                    : [],
              ),
              child: Row(
                children: [
                  Text(_tabs[i].$1,
                      style: const TextStyle(fontSize: 14)),
                  const SizedBox(width: 7),
                  Text(
                    _tabs[i].$2,
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : AppColors.textSecondary,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ─── CATEGORY FILTER ─────────────────────────────────────────────

class _CategoryFilter extends StatelessWidget {
  final PlaceCategory? selected;
  final ValueChanged<PlaceCategory?> onSelect;

  const _CategoryFilter({required this.selected, required this.onSelect});

  static const _categories = [
    (null, '🌐', 'All'),
    (PlaceCategory.food, '🍽️', 'Food'),
    (PlaceCategory.shopping, '🛍️', 'Shop'),
    (PlaceCategory.lounge, '🛋️', 'Lounge'),
    (PlaceCategory.transport, '🚇', 'Transit'),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: _categories.map((c) {
          final isSelected = c.$1 == selected;
          return GestureDetector(
            onTap: () => onSelect(c.$1),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.accent.withOpacity(0.15)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(AppRadius.pill),
                border: Border.all(
                  color: isSelected
                      ? AppColors.accent
                      : AppColors.cardBorder,
                ),
              ),
              child: Row(
                children: [
                  Text(c.$2, style: const TextStyle(fontSize: 13)),
                  const SizedBox(width: 5),
                  Text(
                    c.$3,
                    style: TextStyle(
                      color: isSelected
                          ? AppColors.accent
                          : AppColors.textSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ─── PLACE LIST CARD ─────────────────────────────────────────────

class _PlaceListCard extends StatelessWidget {
  final AirportPlace place;
  const _PlaceListCard({required this.place});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: () {},
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppRadius.md),
              border:
                  Border.all(color: AppColors.primary.withOpacity(0.2)),
            ),
            child: Center(
              child: Text(place.emoji,
                  style: const TextStyle(fontSize: 28)),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(place.name,
                          style: AppTextStyles.heading3
                              .copyWith(fontSize: 16),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                    ),
                    StatusBadge(
                      label: place.isOpen ? 'Open' : 'Closed',
                      color: place.isOpen
                          ? AppColors.success
                          : AppColors.error,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                    '${place.category} • ${place.terminal} ${place.level}',
                    style: AppTextStyles.bodySmall),
                const SizedBox(height: 8),
                Row(
                  children: [
                    RatingStars(
                        rating: place.rating,
                        reviewCount: place.reviewCount),
                    const Spacer(),
                    const Icon(Icons.directions_walk_rounded,
                        size: 13, color: AppColors.textMuted),
                    const SizedBox(width: 3),
                    Text(place.walkTime, style: AppTextStyles.caption),
                    const SizedBox(width: 10),
                    Text(place.priceRange,
                        style: const TextStyle(
                            color: AppColors.accent,
                            fontSize: 12,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── BOOKING CARD ────────────────────────────────────────────────

class _BookingCard extends StatelessWidget {
  final BookingOption option;
  const _BookingCard({required this.option});

  Color get _accentColor => switch (option.type) {
        BookingType.hotel => const Color(0xFF8B5CF6),
        BookingType.transfer => AppColors.primary,
        BookingType.carRental => AppColors.accent,
      };

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: () {},
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: _accentColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: _accentColor.withOpacity(0.25)),
            ),
            child: Center(
              child: Text(option.icon,
                  style: const TextStyle(fontSize: 26)),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(option.title, style: AppTextStyles.heading3.copyWith(fontSize: 15)),
                const SizedBox(height: 3),
                Text(option.subtitle, style: AppTextStyles.bodySmall),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: _accentColor.withOpacity(0.12),
                        borderRadius:
                            BorderRadius.circular(AppRadius.pill),
                      ),
                      child: Text(
                        option.duration,
                        style: TextStyle(
                            color: _accentColor,
                            fontSize: 11,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                option.price,
                style: TextStyle(
                  color: _accentColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [_accentColor, _accentColor.withOpacity(0.7)],
                  ),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  boxShadow: [
                    BoxShadow(
                      color: _accentColor.withOpacity(0.4),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: const Text(
                  'Book',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
