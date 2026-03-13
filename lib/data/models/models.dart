// ─── Flight Model ───────────────────────────────────────────────
class Flight {
  final String flightNumber;
  final String airline;
  final String airlineLogo;
  final String destination;
  final String destinationCode;
  final String departureTime;
  final String? estimatedTime;
  final String gate;
  final String terminal;
  final FlightStatus status;
  final bool isBoarding;

  const Flight({
    required this.flightNumber,
    required this.airline,
    required this.airlineLogo,
    required this.destination,
    required this.destinationCode,
    required this.departureTime,
    this.estimatedTime,
    required this.gate,
    required this.terminal,
    required this.status,
    this.isBoarding = false,
  });
}

enum FlightStatus { onTime, delayed, boarding, departed, cancelled }

// ─── Place Model ────────────────────────────────────────────────
class AirportPlace {
  final String id;
  final String name;
  final String category;
  final PlaceCategory type;
  final String terminal;
  final String level;
  final double rating;
  final int reviewCount;
  final String priceRange;
  final String distance;
  final String walkTime;
  final bool isOpen;
  final String openHours;
  final String description;
  final List<String> tags;
  final String emoji;

  const AirportPlace({
    required this.id,
    required this.name,
    required this.category,
    required this.type,
    required this.terminal,
    required this.level,
    required this.rating,
    required this.reviewCount,
    required this.priceRange,
    required this.distance,
    required this.walkTime,
    required this.isOpen,
    required this.openHours,
    required this.description,
    required this.tags,
    required this.emoji,
  });
}

enum PlaceCategory { food, shopping, lounge, transport, facilities, health }

// ─── Booking Model ──────────────────────────────────────────────
class BookingOption {
  final String id;
  final String title;
  final String subtitle;
  final String price;
  final String duration;
  final String icon;
  final BookingType type;

  const BookingOption({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.duration,
    required this.icon,
    required this.type,
  });
}

enum BookingType { hotel, transfer, carRental }

// ─── Navigation Route ────────────────────────────────────────────
class NavigationRoute {
  final String from;
  final String to;
  final String distance;
  final String walkTime;
  final List<String> steps;

  const NavigationRoute({
    required this.from,
    required this.to,
    required this.distance,
    required this.walkTime,
    required this.steps,
  });
}
