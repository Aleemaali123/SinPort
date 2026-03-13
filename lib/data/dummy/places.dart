
class Place {
  final String name;
  final String subtitle;
  final double x;
  final double y;
  final String type;
  final String walkTime;
  final double distance;
  const Place({
    required this.name,
    required this.subtitle,
    required this.x,
    required this.y,
    required this.type,
    this.walkTime = '10 min on foot',
    this.distance = 0.8,
  });
}





const kPlaces = [
  Place(name: 'Gate 1C', subtitle: 'Airport infrastructure', x: 0.42, y: 0.38, type: 'gate', walkTime: '15 min on foot', distance: 1.1),
  Place(name: 'Gate 2A', subtitle: 'Airport infrastructure', x: 0.22, y: 0.30, type: 'gate', walkTime: '8 min on foot', distance: 0.6),
  Place(name: 'Starbucks', subtitle: 'Coffee & Café', x: 0.65, y: 0.50, type: 'shop', walkTime: '5 min on foot', distance: 0.3),
  Place(name: 'Samsung', subtitle: 'Electronics store', x: 0.73, y: 0.36, type: 'shop', walkTime: '7 min on foot', distance: 0.5),
  Place(name: 'Dyson', subtitle: 'Electronics store', x: 0.63, y: 0.23, type: 'shop', walkTime: '6 min on foot', distance: 0.4),
  Place(name: 'Pandora', subtitle: 'Jewellery store', x: 0.79, y: 0.56, type: 'shop', walkTime: '9 min on foot', distance: 0.7),
  Place(name: 'Lounge', subtitle: 'Premium lounge', x: 0.30, y: 0.60, type: 'lounge', walkTime: '12 min on foot', distance: 0.9),
  Place(name: 'ATM', subtitle: 'Cash machine', x: 0.50, y: 0.65, type: 'atm', walkTime: '3 min on foot', distance: 0.2),
];

const kSuggestions = [
  Place(name: 'Gate 1C', subtitle: 'Airport infrastructure · Level 1', x: 0.42, y: 0.38, type: 'gate', walkTime: '15 min on foot', distance: 1.1),
  Place(name: 'Gate 2A', subtitle: 'Airport infrastructure · Level 2', x: 0.22, y: 0.30, type: 'gate', walkTime: '8 min on foot', distance: 0.6),
  Place(name: 'Gate 3B', subtitle: 'Airport infrastructure · Level 1', x: 0.55, y: 0.44, type: 'gate', walkTime: '11 min on foot', distance: 0.85),
  Place(name: 'Starbucks', subtitle: 'Coffee & Café · Level 2', x: 0.65, y: 0.50, type: 'shop', walkTime: '5 min on foot', distance: 0.3),
  Place(name: 'SilverKris Lounge', subtitle: 'Premium Lounge · Level 3', x: 0.30, y: 0.58, type: 'lounge', walkTime: '12 min on foot', distance: 0.9),
  Place(name: 'Samsung Store', subtitle: 'Electronics · Level 2', x: 0.73, y: 0.36, type: 'shop', walkTime: '7 min on foot', distance: 0.5),
  Place(name: 'Changi ATM', subtitle: 'Cash machine · Level 1', x: 0.50, y: 0.62, type: 'atm', walkTime: '3 min on foot', distance: 0.2),
  Place(name: 'Duty Free', subtitle: 'Shopping · Level 2', x: 0.38, y: 0.45, type: 'shop', walkTime: '6 min on foot', distance: 0.4),
];