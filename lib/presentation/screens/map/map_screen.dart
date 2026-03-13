import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/dummy/places.dart';

// ─────────────────────────────────────────────────────────────────
// COLORS
// ─────────────────────────────────────────────────────────────────
class _C {
  static const bg = Color(0xFF1A1F2E);
  static const mapBg = Color(0xFF1E2535);
  static const yellow = Color(0xFFE8B800);
  static const grey = Color(0xFF6B7280);
  static const lightGrey = Color(0xFFF3F4F6);
  static const building = Color(0xFF2D3548);
  static const buildingTop = Color(0xFF374060);
  static const buildingDark = Color(0xFF232A3A);
}





// ─────────────────────────────────────────────────────────────────
// MAP SCREEN
// ─────────────────────────────────────────────────────────────────
class MapScreen extends StatefulWidget {
  const MapScreen({super.key});
  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> with TickerProviderStateMixin {
  int _state = 0;
  int _floor = 1;
  int _filterSel = -1;
  Place? _place;
  bool _showSearch = false;
  String _query = '';
  final _searchCtrl = TextEditingController();
  final _searchFocus = FocusNode();

  late final AnimationController _popupCtrl;
  late final Animation<Offset> _popupSlide;
  late final Animation<double> _popupFade;
  late final AnimationController _navCtrl;
  late final Animation<double> _navFade;

  @override
  void initState() {
    super.initState();
    _popupCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 340));
    _popupSlide = Tween<Offset>(begin: const Offset(0, 1.2), end: Offset.zero)
        .animate(CurvedAnimation(parent: _popupCtrl, curve: Curves.easeOutCubic));
    _popupFade = CurvedAnimation(parent: _popupCtrl, curve: Curves.easeOut);
    _navCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 280));
    _navFade = CurvedAnimation(parent: _navCtrl, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _popupCtrl.dispose();
    _navCtrl.dispose();
    _searchCtrl.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  void _selectPlace(Place p) {
    setState(() { _place = p; _state = 1; _showSearch = false; _searchCtrl.text = p.name; });
    _popupCtrl.forward(from: 0);
    _navCtrl.reverse();
  }

  void _buildRoute() { setState(() => _state = 2); _popupCtrl.forward(from: 0); }

  void _startNav() {
    setState(() => _state = 3);
    _popupCtrl.forward(from: 0);
    _navCtrl.forward(from: 0);
  }

  void _cancel() {
    setState(() { _state = 0; _place = null; _showSearch = false; _searchCtrl.clear(); _query = ''; });
    _popupCtrl.reverse();
    _navCtrl.reverse();
  }

  List<Place> get _filtered => _query.isEmpty
      ? kSuggestions
      : kSuggestions.where((p) =>
  p.name.toLowerCase().contains(_query.toLowerCase()) ||
      p.subtitle.toLowerCase().contains(_query.toLowerCase())).toList();

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final top = mq.padding.top;
    final w = mq.size.width;
    final h = mq.size.height;

    return Scaffold(
      backgroundColor: _C.bg,
      body: Stack(
        children: [

          // ── MAP ─────────────────────────────────────────────
          Positioned.fill(
            child: _IsometricMap(
              showRoute: _state == 2 || _state == 3,
              selected: _place,
              places: kPlaces,
              onTap: _selectPlace,
              screenW: w,
              screenH: h,
            ),
          ),

          // ── NAV TURN BANNER ──────────────────────────────────
          if (_state == 3)
            Positioned(
              top: top + 12,
              left: 16,
              right: 16,
              child: FadeTransition(
                opacity: _navFade,
                child: const _TurnBanner(),
              ),
            ),

          // ── SEARCH BAR + CHIPS ───────────────────────────────
          if (_state != 3)
            Positioned(
              top: top + 12,
              left: 16,
              right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SearchBar(
                    ctrl: _searchCtrl,
                    focus: _searchFocus,
                    showBack: _showSearch,
                    onTap: () { setState(() => _showSearch = true); _searchFocus.requestFocus(); },
                    onChanged: (q) => setState(() => _query = q),
                    onBack: () {
                      setState(() { _showSearch = false; _searchCtrl.clear(); _query = ''; });
                      _searchFocus.unfocus();
                    },
                  ),
                  if (!_showSearch) ...[
                    const SizedBox(height: 10),
                    _FilterChips(
                      selected: _filterSel,
                      onSelect: (i) => setState(() => _filterSel = _filterSel == i ? -1 : i),
                    ),
                  ],
                ],
              ),
            ),

          // ── SEARCH LIST ───────────────────────────────────────
          if (_showSearch)
            Positioned(
              top: top + 72,
              left: 16,
              right: 16,
              child: _SearchList(suggestions: _filtered, onSelect: _selectPlace),
            ),

          // ── FLOOR SELECTOR ────────────────────────────────────
          if (!_showSearch)
            Positioned(
              left: 16,
              top: h * 0.36,
              child: _FloorSelector(
                selected: _floor,
                onSelect: (f) => setState(() => _floor = f),
              ),
            ),

          // ── ZOOM CONTROLS ─────────────────────────────────────
          if (!_showSearch)
            Positioned(
              right: 16,
              top: h * 0.36,
              child: const _ZoomControls(),
            ),

          // ── POPUP: info ───────────────────────────────────────
          if (_state == 1 && _place != null)
            Positioned(
              bottom: 84,
              left: 16,
              right: 16,
              child: SlideTransition(
                position: _popupSlide,
                child: FadeTransition(
                  opacity: _popupFade,
                  child: _InfoPopup(
                    place: _place!,
                    onClose: _cancel,
                    onRoute: _buildRoute,
                  ),
                ),
              ),
            ),

          // ── POPUP: route ──────────────────────────────────────
          if (_state == 2 && _place != null)
            Positioned(
              bottom: 84,
              left: 16,
              right: 16,
              child: SlideTransition(
                position: _popupSlide,
                child: FadeTransition(
                  opacity: _popupFade,
                  child: _RoutePopup(
                    place: _place!,
                    onClose: _cancel,
                    onGo: _startNav,
                  ),
                ),
              ),
            ),

          // ── POPUP: navigate ───────────────────────────────────
          if (_state == 3)
            Positioned(
              bottom: 84,
              left: 16,
              right: 16,
              child: FadeTransition(
                opacity: _navFade,
                child: _NavPopup(onCancel: _cancel),
              ),
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// ISOMETRIC MAP
// ─────────────────────────────────────────────────────────────────
class _IsometricMap extends StatelessWidget {
  final bool showRoute;
  final Place? selected;
  final List<Place> places;
  final void Function(Place) onTap;
  final double screenW, screenH;

  const _IsometricMap({
    required this.showRoute,
    required this.selected,
    required this.places,
    required this.onTap,
    required this.screenW,
    required this.screenH,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: CustomPaint(
            painter: _MapPainter(showRoute: showRoute, selected: selected),
          ),
        ),
        ...places.map((p) => Positioned(
          left: p.x * screenW - 18,
          top: p.y * screenH - 18,
          child: GestureDetector(
            onTap: () => onTap(p),
            child: _Pin(place: p, active: selected?.name == p.name),
          ),
        )),
      ],
    );
  }
}

class _MapPainter extends CustomPainter {
  final bool showRoute;
  final Place? selected;
  const _MapPainter({required this.showRoute, this.selected});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Background
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), Paint()..color = _C.mapBg);

    // Isometric tile floor
    _drawTiles(canvas, w, h);

    // Buildings
    _buildings(w, h).forEach((b) => _drawBuilding(canvas, b));

    // Route
    if (showRoute) _drawRoute(canvas, w, h);

    // Plane decorations
    _plane(canvas, Offset(w * 0.35, h * 0.13), 1.0);
    _plane(canvas, Offset(w * 0.62, h * 0.08), 0.68);
  }

  void _drawTiles(Canvas canvas, double w, double h) {
    const tw = 58.0;
    const th = 29.0;
    final tile = Paint()..color = const Color(0xFF242C3E);
    final edge = Paint()
      ..color = const Color(0xFF1B2230)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7;

    for (int r = -3; r < 22; r++) {
      for (int c = -3; c < 16; c++) {
        final cx = c * tw + (r.isOdd ? tw / 2 : 0);
        final cy = r * th / 2 + h * 0.08;
        final path = Path()
          ..moveTo(cx, cy - th / 2)
          ..lineTo(cx + tw / 2, cy)
          ..lineTo(cx, cy + th / 2)
          ..lineTo(cx - tw / 2, cy)
          ..close();
        canvas.drawPath(path, tile);
        canvas.drawPath(path, edge);
      }
    }
  }

  List<_Bldg> _buildings(double w, double h) => [
    _Bldg(w * 0.42, h * 0.38, 115, 72, 82, sel: selected?.name == 'Gate 1C'),
    _Bldg(w * 0.20, h * 0.31, 62, 50, 42),
    _Bldg(w * 0.18, h * 0.50, 68, 46, 36),
    _Bldg(w * 0.71, h * 0.28, 56, 40, 32),
    _Bldg(w * 0.76, h * 0.44, 64, 44, 26),
    _Bldg(w * 0.68, h * 0.62, 50, 38, 20),
    _Bldg(w * 0.40, h * 0.66, 82, 52, 30),
    _Bldg(w * 0.58, h * 0.72, 60, 42, 22),
    _Bldg(w * 0.28, h * 0.73, 46, 32, 18),
    _Bldg(w * 0.86, h * 0.34, 40, 30, 16),
    _Bldg(w * 0.10, h * 0.65, 52, 36, 24),
    _Bldg(w * 0.88, h * 0.56, 44, 34, 20),
  ];

  void _drawBuilding(Canvas canvas, _Bldg b) {
    final cx = b.cx;
    final cy = b.cy;
    final hw = b.w / 2;
    final hd = b.d / 2;
    final fh = b.f.toDouble();

    final topC = b.sel ? AppColors.primaryDark : AppColors.primary;
    final leftC = b.sel ? const Color(0xFFB08A00) : AppColors.primaryDark;
    final rightC = b.sel ? const Color(0xFF7A6000) : AppColors.primaryDark;

    final top = Path()
      ..moveTo(cx, cy - hd)
      ..lineTo(cx + hw, cy)
      ..lineTo(cx, cy + hd)
      ..lineTo(cx - hw, cy)
      ..close();
    final left = Path()
      ..moveTo(cx - hw, cy)
      ..lineTo(cx, cy + hd)
      ..lineTo(cx, cy + hd + fh)
      ..lineTo(cx - hw, cy + fh)
      ..close();
    final right = Path()
      ..moveTo(cx + hw, cy)
      ..lineTo(cx, cy + hd)
      ..lineTo(cx, cy + hd + fh)
      ..lineTo(cx + hw, cy + fh)
      ..close();

    canvas.drawPath(right, Paint()..color = rightC);
    canvas.drawPath(left, Paint()..color = leftC);
    canvas.drawPath(top, Paint()..color = topC);

    final stroke = Paint()
      ..color = Colors.black.withOpacity(0.30)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;
    canvas.drawPath(top, stroke);
    canvas.drawPath(left, stroke);
    canvas.drawPath(right, stroke);

    // Window dots
    if (!b.sel && fh > 28) {
      final win = Paint()..color = const Color(0xFF4A5568).withOpacity(0.5);
      for (int row = 0; row < 3; row++) {
        for (int col = 0; col < 2; col++) {
          canvas.drawCircle(
              Offset(cx - hw + 14 + col * 18, cy + hd + 10 + row * 14), 2.2, win);
        }
      }
    }
  }

  void _drawRoute(Canvas canvas, double w, double h) {
    final paint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 5.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(w * 0.50, h * 0.78)
      ..lineTo(w * 0.50, h * 0.64)
      ..lineTo(w * 0.36, h * 0.56)
      ..lineTo(w * 0.36, h * 0.46)
      ..lineTo(w * 0.42, h * 0.38);

    canvas.drawPath(path, paint);

    // User dot
    canvas.drawCircle(Offset(w * 0.50, h * 0.78), 9.5, Paint()..color = AppColors.primary);
    canvas.drawCircle(Offset(w * 0.50, h * 0.78), 5.5, Paint()..color = Colors.white);

    // Tail curl
    final tail = Path()
      ..moveTo(w * 0.50, h * 0.78)
      ..quadraticBezierTo(w * 0.43, h * 0.82, w * 0.43, h * 0.87);
    canvas.drawPath(tail, paint);
  }

  void _plane(Canvas canvas, Offset c, double s) {
    final p = Paint()..color = const Color(0xFF374060);
    canvas.drawPath(
        Path()
          ..moveTo(c.dx, c.dy - 22 * s)
          ..lineTo(c.dx + 5 * s, c.dy + 10 * s)
          ..lineTo(c.dx - 5 * s, c.dy + 10 * s)
          ..close(),
        p);
    canvas.drawPath(
        Path()
          ..moveTo(c.dx - 25 * s, c.dy + 2 * s)
          ..lineTo(c.dx + 25 * s, c.dy + 2 * s)
          ..lineTo(c.dx + 5 * s, c.dy + 8 * s)
          ..lineTo(c.dx - 5 * s, c.dy + 8 * s)
          ..close(),
        p);
    canvas.drawPath(
        Path()
          ..moveTo(c.dx - 10 * s, c.dy + 10 * s)
          ..lineTo(c.dx + 10 * s, c.dy + 10 * s)
          ..lineTo(c.dx + 6 * s, c.dy + 18 * s)
          ..lineTo(c.dx - 6 * s, c.dy + 18 * s)
          ..close(),
        p);
  }

  @override
  bool shouldRepaint(covariant _MapPainter old) =>
      old.showRoute != showRoute || old.selected != selected;
}

class _Bldg {
  final double cx, cy, w, d;
  final int f;
  final bool sel;
  const _Bldg(this.cx, this.cy, this.w, this.d, this.f, {this.sel = false});
}

// ─────────────────────────────────────────────────────────────────
// PIN
// ─────────────────────────────────────────────────────────────────
class _Pin extends StatelessWidget {
  final Place place;
  final bool active;
  const _Pin({required this.place, this.active = false});

  IconData get _icon => switch (place.type) {
    'gate' => Icons.door_sliding_outlined,
    'shop' => Icons.shopping_bag_outlined,
    'lounge' => Icons.airline_seat_recline_extra_rounded,
    'atm' => Icons.atm_rounded,
    _ => Icons.place_rounded,
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: active ? 38 : 28,
          height: active ? 38 : 28,
          decoration: BoxDecoration(
            color: active ? AppColors.primary : Colors.white.withOpacity(0.92),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: (active ? AppColors.primary : Colors.black).withOpacity(0.35),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Icon(_icon, size: active ? 20 : 14, color: active ? Colors.black : _C.grey),
        ),
        Container(width: 2, height: 5, color: active ? AppColors.primary : Colors.white.withOpacity(0.6)),
        Container(
          width: 6, height: 6,
          decoration: BoxDecoration(
            color: active ? AppColors.primary : Colors.white.withOpacity(0.6),
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// SEARCH BAR
// ─────────────────────────────────────────────────────────────────
class _SearchBar extends StatelessWidget {
  final TextEditingController ctrl;
  final FocusNode focus;
  final bool showBack;
  final VoidCallback onTap;
  final ValueChanged<String> onChanged;
  final VoidCallback onBack;
  const _SearchBar({
    required this.ctrl,
    required this.focus,
    required this.showBack,
    required this.onTap,
    required this.onChanged,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: showBack ? onBack : null,
          child: Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.primaryDark,
              borderRadius: BorderRadius.circular(13),
              boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 12, offset: const Offset(0, 4))],
            ),
            child: Icon(showBack ? Icons.arrow_back_rounded : Icons.search_rounded, color: Colors.white, size: 22),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.14), blurRadius: 12, offset: const Offset(0, 4))],
            ),
            child: TextField(
              controller: ctrl,
              focusNode: focus,
              onChanged: onChanged,
              onTap: onTap,
              style: const TextStyle(color: Colors.black87, fontSize: 14, fontWeight: FontWeight.w500),
              decoration: const InputDecoration(
                hintText: 'Search location...',
                hintStyle: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                isDense: true,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// SEARCH LIST
// ─────────────────────────────────────────────────────────────────
class _SearchList extends StatelessWidget {
  final List<Place> suggestions;
  final void Function(Place) onSelect;
  const _SearchList({required this.suggestions, required this.onSelect});

  IconData _icon(String type) => switch (type) {
    'gate' => Icons.door_sliding_outlined,
    'shop' => Icons.shopping_bag_outlined,
    'lounge' => Icons.airline_seat_recline_extra_rounded,
    'atm' => Icons.atm_rounded,
    _ => Icons.place_rounded,
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.55),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.18), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: ListView.separated(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemCount: suggestions.length,
          separatorBuilder: (_, __) => const Divider(height: 1, color: Color(0xFFF3F4F6), indent: 56),
          itemBuilder: (_, i) {
            final p = suggestions[i];
            return GestureDetector(
              onTap: () => onSelect(p),
              child: Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(color: _C.lightGrey, borderRadius: BorderRadius.circular(10)),
                      child: Icon(_icon(p.type), color: _C.grey, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p.name, style: const TextStyle(color: Colors.black87, fontSize: 15, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 2),
                          Text(p.subtitle, style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 12)),
                        ],
                      ),
                    ),
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(color: _C.lightGrey, shape: BoxShape.circle),
                      child: const Icon(Icons.north_west_rounded, size: 13, color: Color(0xFF9CA3AF)),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// FILTER CHIPS
// ─────────────────────────────────────────────────────────────────
class _FilterChips extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onSelect;
  const _FilterChips({required this.selected, required this.onSelect});

  static const _items = [
    (Icons.shopping_bag_outlined, 'Shopping'),
    (Icons.door_sliding_outlined, 'Gates'),
    (Icons.atm_rounded, 'ATM'),
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: List.generate(_items.length, (i) {
        final sel = selected == i;
        return GestureDetector(
          onTap: () => onSelect(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 170),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: sel ? AppColors.primary : Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 8, offset: const Offset(0, 3))],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(_items[i].$1, size: 16, color: sel ? Colors.black : _C.grey),
                const SizedBox(width: 6),
                Text(_items[i].$2, style: TextStyle(color: sel ? Colors.black : _C.grey, fontSize: 13, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        );
      }),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// FLOOR SELECTOR
// ─────────────────────────────────────────────────────────────────
class _FloorSelector extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onSelect;
  const _FloorSelector({required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [2, 1, -1].map((f) {
        final active = f == selected;
        return GestureDetector(
          onTap: () => onSelect(f),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 44,
            height: 44,
            margin: const EdgeInsets.only(bottom: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: active ? Border.all(color: AppColors.primary, width: 2.5) : null,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 8, offset: const Offset(0, 3))],
            ),
            child: Center(
              child: Text(
                '$f',
                style: TextStyle(
                  color: active ? Colors.black : _C.grey,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// ZOOM CONTROLS
// ─────────────────────────────────────────────────────────────────
class _ZoomControls extends StatelessWidget {
  const _ZoomControls();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [Icons.add_rounded, Icons.remove_rounded, Icons.my_location_rounded].map((icon) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.14), blurRadius: 8, offset: const Offset(0, 3))],
            ),
            child: Icon(icon, color: _C.grey, size: 20),
          ),
        );
      }).toList(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// TURN BANNER
// ─────────────────────────────────────────────────────────────────
class _TurnBanner extends StatelessWidget {
  const _TurnBanner();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.primaryDark,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.45), blurRadius: 20, offset: const Offset(0, 6))],
      ),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: Colors.black.withOpacity(0.12), shape: BoxShape.circle),
            child: const Icon(Icons.turn_left_rounded, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 14),
          const Text(
            '100 m turn left',
            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: -0.3),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// POPUP 1 — INFO
// ─────────────────────────────────────────────────────────────────
class _InfoPopup extends StatelessWidget {
  final Place place;
  final VoidCallback onClose;
  final VoidCallback onRoute;
  const _InfoPopup({required this.place, required this.onClose, required this.onRoute});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.18), blurRadius: 24, offset: const Offset(0, 8))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(place.name, style: const TextStyle(color: Colors.black87, fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: -0.3)),
                          const SizedBox(height: 4),
                          Text(place.subtitle, style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 14)),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: onClose,
                      child: Container(
                        width: 30, height: 30,
                        decoration: BoxDecoration(color: _C.lightGrey, shape: BoxShape.circle),
                        child: const Icon(Icons.close_rounded, color: Color(0xFF6B7280), size: 16),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _SmallBtn(icon: Icons.share_outlined),
                    const SizedBox(width: 10),
                    _SmallBtn(icon: Icons.bookmark_border_rounded),
                  ],
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onRoute,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
              decoration: const BoxDecoration(
                color: AppColors.primaryDark,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Build a route', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                  Icon(Icons.north_east_rounded, color: Colors.black, size: 22),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SmallBtn extends StatelessWidget {
  final IconData icon;
  const _SmallBtn({required this.icon});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44, height: 44,
      decoration: BoxDecoration(color: _C.lightGrey, borderRadius: BorderRadius.circular(12)),
      child: Icon(icon, color: _C.grey, size: 20),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// POPUP 2 — ROUTE PREVIEW
// ─────────────────────────────────────────────────────────────────
class _RoutePopup extends StatelessWidget {
  final Place place;
  final VoidCallback onClose;
  final VoidCallback onGo;
  const _RoutePopup({required this.place, required this.onClose, required this.onGo});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.18), blurRadius: 24, offset: const Offset(0, 8))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              children: [
                // A → B fields
                Container(
                  decoration: BoxDecoration(color: _C.lightGrey, borderRadius: BorderRadius.circular(14)),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
                        child: Row(
                          children: [
                            Container(
                              width: 24, height: 24,
                              decoration: BoxDecoration(color: _C.grey, borderRadius: BorderRadius.circular(6)),
                              child: const Center(child: Text('A', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700))),
                            ),
                            const SizedBox(width: 12),
                            const Expanded(child: Text('Your location', style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14))),
                            Container(
                              width: 28, height: 28,
                              decoration: BoxDecoration(color: _C.grey, shape: BoxShape.circle),
                              child: const Icon(Icons.my_location_rounded, color: Colors.white, size: 14),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Row(children: [
                          const SizedBox(width: 36),
                          Expanded(child: Container(height: 1, color: const Color(0xFFE5E7EB))),
                        ]),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(14, 8, 14, 14),
                        child: Row(
                          children: [
                            Container(
                              width: 24, height: 24,
                              decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(6)),
                              child: const Center(child: Text('B', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700))),
                            ),
                            const SizedBox(width: 12),
                            Expanded(child: Text(place.name, style: const TextStyle(color: Colors.black87, fontSize: 14, fontWeight: FontWeight.w600))),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Place info
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(place.name, style: const TextStyle(color: Colors.black87, fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: -0.3)),
                const SizedBox(height: 3),
                Text(place.subtitle, style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 13)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.directions_walk_rounded, size: 16, color: Color(0xFF6B7280)),
                    const SizedBox(width: 6),
                    Text(
                      '${place.walkTime}  ·  ${place.distance} km',
                      style: const TextStyle(color: Colors.black87, fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onGo,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
              decoration: const BoxDecoration(
                color: AppColors.primaryDark,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Let's go", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                  Icon(Icons.north_east_rounded, color: Colors.black, size: 22),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// POPUP 3 — NAVIGATION STATS
// ─────────────────────────────────────────────────────────────────
class _NavPopup extends StatelessWidget {
  final VoidCallback onCancel;
  const _NavPopup({required this.onCancel});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.18), blurRadius: 24, offset: const Offset(0, 8))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
            child: Row(
              children: [
                _NavStat(value: '10:00', label: 'Arrival'),
                Container(width: 1, height: 40, color: const Color(0xFFE5E7EB)),
                _NavStat(value: '1 km', label: 'Distance'),
                Container(width: 1, height: 40, color: const Color(0xFFE5E7EB)),
                _NavStat(value: '5 min', label: 'On the way'),
              ],
            ),
          ),
          Container(
            decoration: const BoxDecoration(border: Border(top: BorderSide(color: Color(0xFFF3F4F6)))),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Cancel', style: TextStyle(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.w600)),
                GestureDetector(
                  onTap: onCancel,
                  child: Container(
                    width: 30, height: 30,
                    decoration: BoxDecoration(color: _C.lightGrey, shape: BoxShape.circle),
                    child: const Icon(Icons.close_rounded, color: Color(0xFF6B7280), size: 16),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavStat extends StatelessWidget {
  final String value;
  final String label;
  const _NavStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value, style: const TextStyle(color: Colors.black87, fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: -0.5)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 12)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────
// BOTTOM NAV
// ─────────────────────────────────────────────────────────────────

