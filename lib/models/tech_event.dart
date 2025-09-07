class TechEvent {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String location;
  final double latitude;
  final double longitude;
  final String platform;
  final String ticketingUrl;
  final bool hasCallForPapers;
  final DateTime? cfpDeadline;
  final String organizer;
  final List<String> tags;

  TechEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.platform,
    required this.ticketingUrl,
    required this.hasCallForPapers,
    this.cfpDeadline,
    required this.organizer,
    required this.tags,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'date': date.toIso8601String(),
    'location': location,
    'latitude': latitude,
    'longitude': longitude,
    'platform': platform,
    'ticketingUrl': ticketingUrl,
    'hasCallForPapers': hasCallForPapers,
    'cfpDeadline': cfpDeadline?.toIso8601String(),
    'organizer': organizer,
    'tags': tags,
  };

  factory TechEvent.fromJson(Map<String, dynamic> json) => TechEvent(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    date: DateTime.parse(json['date']),
    location: json['location'],
    latitude: json['latitude'],
    longitude: json['longitude'],
    platform: json['platform'],
    ticketingUrl: json['ticketingUrl'],
    hasCallForPapers: json['hasCallForPapers'],
    cfpDeadline: json['cfpDeadline'] != null ? DateTime.parse(json['cfpDeadline']) : null,
    organizer: json['organizer'],
    tags: List<String>.from(json['tags']),
  );
}

enum Platform {
  eventbrite('Eventbrite'),
  meetup('Meetup'),
  googleDevelopers('Google Developers Group'),
  facebook('Facebook Events'),
  luma('Luma'),
  other('Other');

  const Platform(this.displayName);
  final String displayName;
}