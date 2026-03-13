import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/dummy/dummy_data.dart';
import '../../widgets/common/common_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _HomeAppBar(),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 8),
                _FlightStatusCard(),
                const SizedBox(height: 28),
                _QuickActionsGrid(),
                const SizedBox(height: 28),
                const SectionHeader(
                  title: 'Quick Navigate',
                  actionLabel: 'See all',
                ),
                const SizedBox(height: 14),
                _QuickDestinationsRow(),
                const SizedBox(height: 28),
                const SectionHeader(
                  title: 'Nearby Places',
                  actionLabel: 'See all',
                ),
                const SizedBox(height: 14),
                _NearbyPlacesRow(),
                const SizedBox(height: 28),
                const SectionHeader(
                  title: 'Book Services',
                ),
                const SizedBox(height: 14),
                _BookingServicesRow(),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── APP BAR ────────────────────────────────────────────────────

class _HomeAppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: AppColors.bg,
      pinned: true,
      expandedHeight: 140,
      collapsedHeight: 70,
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.pin,
        background: Container(
          padding:
              EdgeInsets.fromLTRB(20, MediaQuery.of(context).padding.top + 16, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.location_on_rounded,
                              size: 14, color: AppColors.primary),
                          const SizedBox(width: 4),
                          Text(
                            'Singapore Changi Airport',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      const Text('Good Morning, Aleema 👋',
                          style: AppTextStyles.heading2),
                    ],
                  ),
                  Stack(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          gradient: AppColors.gradientPrimary,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text('A',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18)),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          width: 12,
                          height: 12,
                          decoration: const BoxDecoration(
                            color: AppColors.error,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(62),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          child: AppSearchBar(
            hint: 'Search gates, shops, lounges...',
            readOnly: true,
          ),
        ),
      ),
    );
  }
}

// ─── FLIGHT STATUS CARD ──────────────────────────────────────────

class _FlightStatusCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A56FF), Color(0xFF0B3DB5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.45),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Your Flight',
                      style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.w500)),
                  const SizedBox(height: 2),
                  const Text('SQ 317',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5)),
                ],
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.check_circle_rounded,
                        color: Color(0xFF7FE8B4), size: 14),
                    SizedBox(width: 4),
                    Text('On Time',
                        style: TextStyle(
                            color: Color(0xFF7FE8B4),
                            fontSize: 12,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _FlightEndpoint(code: 'SIN', city: 'Singapore', time: '08:40'),
              Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 1,
                            color: Colors.white.withOpacity(0.3),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          child: const Icon(Icons.flight_rounded,
                              color: Colors.white, size: 18),
                        ),
                        Expanded(
                          child: Container(
                            height: 1,
                            color: Colors.white.withOpacity(0.3),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text('13h 20m',
                        style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
              _FlightEndpoint(code: 'LHR', city: 'London', time: '15:00', alignRight: true),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _FlightDetailChip(icon: Icons.door_sliding_rounded, label: 'Gate D42'),
              const SizedBox(width: 10),
              _FlightDetailChip(icon: Icons.layers_rounded, label: 'Terminal 3'),
              const SizedBox(width: 10),
              _FlightDetailChip(icon: Icons.airline_seat_recline_extra_rounded, label: '24A'),
            ],
          ),
        ],
      ),
    );
  }
}

class _FlightEndpoint extends StatelessWidget {
  final String code;
  final String city;
  final String time;
  final bool alignRight;

  const _FlightEndpoint({
    required this.code,
    required this.city,
    required this.time,
    this.alignRight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          alignRight ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(code,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5)),
        Text(city,
            style:
                const TextStyle(color: Colors.white60, fontSize: 12)),
        const SizedBox(height: 2),
        Text(time,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700)),
      ],
    );
  }
}

class _FlightDetailChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FlightDetailChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: Colors.white.withOpacity(0.15)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 13),
          const SizedBox(width: 5),
          Text(label,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

// ─── QUICK ACTIONS GRID ──────────────────────────────────────────

class _QuickActionsGrid extends StatelessWidget {
  static const _actions = [
    _QuickAction(
      icon: Icons.map_outlined,
      label: 'Navigate',
      color: Color(0xFF1A56FF),
    ),
    _QuickAction(
      icon: Icons.flight_takeoff_rounded,
      label: 'My Flight',
      color: Color(0xFF8B5CF6),
    ),
    _QuickAction(
      icon: Icons.storefront_rounded,
      label: 'Services',
      color: Color(0xFF00D4AA),
    ),
    _QuickAction(
      icon: Icons.local_taxi_rounded,
      label: 'Transfer',
      color: Color(0xFFFFB547),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: _actions
          .map((a) => Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: _QuickActionCard(action: a),
                ),
              ))
          .toList(),
    );
  }
}

class _QuickAction {
  final IconData icon;
  final String label;
  final Color color;
  const _QuickAction({required this.icon, required this.label, required this.color});
}

class _QuickActionCard extends StatelessWidget {
  final _QuickAction action;
  const _QuickActionCard({super.key, required this.action});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: action.color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: action.color.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: action.color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(action.icon, color: action.color, size: 22),
            ),
            const SizedBox(height: 8),
            Text(
              action.label,
              style: TextStyle(
                color: action.color,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── QUICK DESTINATIONS ──────────────────────────────────────────

class _QuickDestinationsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: DummyData.quickDestinations
            .map((d) => Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: _QuickDestCard(data: d),
                ))
            .toList(),
      ),
    );
  }
}

class _QuickDestCard extends StatelessWidget {
  final Map<String, String> data;
  const _QuickDestCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 140,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: AppColors.gradientCard,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(data['emoji']!, style: const TextStyle(fontSize: 26)),
            const SizedBox(height: 10),
            Text(data['name']!,
                style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700),
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
            const SizedBox(height: 3),
            Text(data['detail']!, style: AppTextStyles.caption),
            const SizedBox(height: 10),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.directions_walk_rounded,
                      size: 11, color: AppColors.primary),
                  SizedBox(width: 3),
                  Text('Navigate',
                      style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 10,
                          fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── NEARBY PLACES ───────────────────────────────────────────────

class _NearbyPlacesRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final places = DummyData.places.take(4).toList();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: places
            .map((p) => Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: _NearbyPlaceCard(place: p),
                ))
            .toList(),
      ),
    );
  }
}

class _NearbyPlaceCard extends StatelessWidget {
  final dynamic place;
  const _NearbyPlaceCard({required this.place});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: AppColors.gradientCard,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(place.emoji, style: const TextStyle(fontSize: 28)),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color: place.isOpen
                        ? AppColors.success.withOpacity(0.15)
                        : AppColors.error.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    place.isOpen ? 'Open' : 'Closed',
                    style: TextStyle(
                      color: place.isOpen ? AppColors.success : AppColors.error,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(place.name,
                style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700),
                maxLines: 1,
                overflow: TextOverflow.ellipsis),
            const SizedBox(height: 3),
            Text(place.category, style: AppTextStyles.caption),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.star_rounded,
                    color: AppColors.accentWarm, size: 12),
                const SizedBox(width: 3),
                Text(
                  place.rating.toString(),
                  style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                Text(place.distance, style: AppTextStyles.caption),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─── BOOKING SERVICES ────────────────────────────────────────────

class _BookingServicesRow extends StatelessWidget {
  static const _services = [
    ('🏨', 'Hotels', 'Book a room'),
    ('🚗', 'Transfer', 'Get a ride'),
    ('🚘', 'Car Rental', 'Rent a car'),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: _services
          .map(
            (s) => Expanded(
              child: Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: AppColors.gradientCard,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.$1, style: const TextStyle(fontSize: 26)),
                      const SizedBox(height: 10),
                      Text(s.$2,
                          style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 13,
                              fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text(s.$3, style: AppTextStyles.caption),
                    ],
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
