import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/dummy/dummy_data.dart';
import '../../../data/models/models.dart';
import '../../widgets/common/common_widgets.dart';

class FlightsScreen extends StatefulWidget {
  const FlightsScreen({super.key});

  @override
  State<FlightsScreen> createState() => _FlightsScreenState();
}

class _FlightsScreenState extends State<FlightsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTab = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() => _selectedTab = _tabController.index);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          _FlightsHeader(tabController: _tabController),
          _DateStrip(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _FlightsList(flights: DummyData.flights),
                _FlightsList(
                  flights: DummyData.flights.reversed.toList(),
                  isArrivals: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── HEADER ──────────────────────────────────────────────────────

class _FlightsHeader extends StatelessWidget {
  final TabController tabController;
  const _FlightsHeader({required this.tabController});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.bg,
      padding: EdgeInsets.fromLTRB(
          20, MediaQuery.of(context).padding.top + 16, 20, 0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Flight Board', style: AppTextStyles.heading1),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border:
                      Border.all(color: AppColors.primary.withOpacity(0.25)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.refresh_rounded,
                        color: AppColors.primary, size: 15),
                    SizedBox(width: 4),
                    Text('Live',
                        style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Tab Bar
          Container(
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.surfaceElevated,
              borderRadius: BorderRadius.circular(AppRadius.pill),
              border: Border.all(color: AppColors.cardBorder),
            ),
            child: TabBar(
              controller: tabController,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                gradient: AppColors.gradientPrimary,
                borderRadius: BorderRadius.circular(AppRadius.pill),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.4),
                    blurRadius: 10,
                  ),
                ],
              ),
              dividerColor: Colors.transparent,
              splashFactory: NoSplash.splashFactory,
              tabs: const [
                Tab(text: '✈️ Departures'),
                Tab(text: '🛬 Arrivals'),
              ],
              labelStyle: const TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w700),
              unselectedLabelStyle:
                  const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              labelColor: Colors.white,
              unselectedLabelColor: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// ─── DATE STRIP ──────────────────────────────────────────────────

class _DateStrip extends StatefulWidget {
  @override
  State<_DateStrip> createState() => _DateStripState();
}

class _DateStripState extends State<_DateStrip> {
  int _selected = 0;
  final _dates = ['Today', 'Tomorrow', 'Thu 15', 'Fri 16'];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      color: AppColors.bg,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: List.generate(_dates.length, (i) {
            final isSelected = i == _selected;
            return GestureDetector(
              onTap: () => setState(() => _selected = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(right: 8),
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.cardBorder,
                  ),
                ),
                child: Text(
                  _dates[i],
                  style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : AppColors.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

// ─── FLIGHTS LIST ────────────────────────────────────────────────

class _FlightsList extends StatelessWidget {
  final List<Flight> flights;
  final bool isArrivals;

  const _FlightsList({required this.flights, this.isArrivals = false});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
      physics: const BouncingScrollPhysics(),
      itemCount: flights.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (_, i) =>
          _FlightCard(flight: flights[i], isArrivals: isArrivals),
    );
  }
}

// ─── FLIGHT CARD ─────────────────────────────────────────────────

class _FlightCard extends StatelessWidget {
  final Flight flight;
  final bool isArrivals;

  const _FlightCard({required this.flight, this.isArrivals = false});

  Color get _statusColor {
    return switch (flight.status) {
      FlightStatus.onTime => AppColors.success,
      FlightStatus.delayed => AppColors.warning,
      FlightStatus.boarding => AppColors.primary,
      FlightStatus.departed => AppColors.textMuted,
      FlightStatus.cancelled => AppColors.error,
    };
  }

  String get _statusLabel {
    return switch (flight.status) {
      FlightStatus.onTime => 'On Time',
      FlightStatus.delayed => 'Delayed',
      FlightStatus.boarding => '🚀 Boarding',
      FlightStatus.departed => 'Departed',
      FlightStatus.cancelled => 'Cancelled',
    };
  }

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: () {},
      child: Column(
        children: [
          Row(
            children: [
              // Airline + flight number
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      flight.flightNumber,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(flight.airline, style: AppTextStyles.bodySmall),
                  ],
                ),
              ),

              // Status
              StatusBadge(label: _statusLabel, color: _statusColor),
            ],
          ),
          const SizedBox(height: 16),

          // Route row
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArrivals ? flight.destinationCode : 'SIN',
                    style: AppTextStyles.heading2,
                  ),
                  Text(
                    isArrivals ? flight.destination : 'Singapore',
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 1,
                          color: AppColors.cardBorder,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Icon(
                          Icons.flight_rounded,
                          color: AppColors.primary,
                          size: 16,
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 1,
                          color: AppColors.cardBorder,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    isArrivals ? 'SIN' : flight.destinationCode,
                    style: AppTextStyles.heading2,
                  ),
                  Text(
                    isArrivals ? 'Singapore' : flight.destination,
                    style: AppTextStyles.caption,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Details row
          Row(
            children: [
              _FlightMeta(
                label: isArrivals ? 'Arrives' : 'Departs',
                value: flight.departureTime,
              ),
              if (flight.estimatedTime != null)
                _FlightMeta(
                  label: 'Estimated',
                  value: flight.estimatedTime!,
                  valueColor: AppColors.warning,
                ),
              _FlightMeta(label: 'Gate', value: flight.gate),
              _FlightMeta(label: 'Terminal', value: flight.terminal),
            ],
          ),

          // Boarding bar
          if (flight.isBoarding) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppRadius.sm),
                border: Border.all(
                    color: AppColors.primary.withOpacity(0.25)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.access_time_rounded,
                      color: AppColors.primary, size: 16),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Boarding now! Please proceed to Gate B14',
                      style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                  GradientButton(
                    label: 'Navigate',
                    onTap: () {},
                    height: 32,
                    width: 90,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _FlightMeta extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _FlightMeta({
    required this.label,
    required this.value,
    this.valueColor = AppColors.textPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.caption),
          const SizedBox(height: 3),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
