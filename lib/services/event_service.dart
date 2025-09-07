import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:gatherings/models/tech_event.dart';
import 'package:gatherings/models/event_filter.dart';

class EventService {
  static const String _eventsKey = 'tech_events';

  static Future<List<TechEvent>> loadEvents() async {
    final prefs = await SharedPreferences.getInstance();
    final eventsJson = prefs.getString(_eventsKey);
    
    if (eventsJson == null) {
      final sampleEvents = _getSampleEvents();
      await saveEvents(sampleEvents);
      return sampleEvents;
    }

    final List<dynamic> eventsList = jsonDecode(eventsJson);
    return eventsList.map((json) => TechEvent.fromJson(json)).toList();
  }

  static Future<void> saveEvents(List<TechEvent> events) async {
    final prefs = await SharedPreferences.getInstance();
    final eventsJson = jsonEncode(events.map((e) => e.toJson()).toList());
    await prefs.setString(_eventsKey, eventsJson);
  }

  static Future<void> addEvent(TechEvent event) async {
    final events = await loadEvents();
    events.add(event);
    await saveEvents(events);
  }

  static List<TechEvent> filterEvents(List<TechEvent> events, EventFilter filter) {
    if (filter.isEmpty) return events;

    return events.where((event) {
      if (filter.platform != null && event.platform != filter.platform) {
        return false;
      }
      
      if (filter.hasCallForPapers != null && 
          event.hasCallForPapers != filter.hasCallForPapers) {
        return false;
      }
      
      if (filter.tags != null && filter.tags!.isNotEmpty) {
        final hasMatchingTag = filter.tags!.any((tag) => 
          event.tags.any((eventTag) => 
            eventTag.toLowerCase().contains(tag.toLowerCase())
          )
        );
        if (!hasMatchingTag) return false;
      }
      
      if (filter.startDate != null && event.date.isBefore(filter.startDate!)) {
        return false;
      }
      
      if (filter.endDate != null && event.date.isAfter(filter.endDate!)) {
        return false;
      }
      
      return true;
    }).toList();
  }

  static List<TechEvent> _getSampleEvents() {
    return [
      TechEvent(
        id: '1',
        title: 'Flutter Forward Conference 2024',
        description: 'Join us for the biggest Flutter conference of the year featuring talks from Google engineers and community leaders.',
        date: DateTime.now().add(const Duration(days: 15)),
        location: 'San Francisco, CA',
        latitude: 37.7749,
        longitude: -122.4194,
        platform: Platform.eventbrite.displayName,
        ticketingUrl: 'https://eventbrite.com/flutter-forward-2024',
        hasCallForPapers: true,
        cfpDeadline: DateTime.now().add(const Duration(days: 7)),
        organizer: 'Google Developer Relations',
        tags: ['Flutter', 'Mobile', 'Cross-platform', 'Google'],
      ),
      TechEvent(
        id: '2',
        title: 'React Native Developers Meetup',
        description: 'Monthly meetup for React Native developers to share knowledge and network.',
        date: DateTime.now().add(const Duration(days: 8)),
        location: 'New York, NY',
        latitude: 40.7128,
        longitude: -74.0060,
        platform: Platform.meetup.displayName,
        ticketingUrl: 'https://meetup.com/react-native-nyc',
        hasCallForPapers: false,
        organizer: 'NYC React Native Community',
        tags: ['React Native', 'JavaScript', 'Mobile'],
      ),
      TechEvent(
        id: '3',
        title: 'AI & Machine Learning Summit',
        description: 'Explore the latest in AI and ML technologies with industry experts.',
        date: DateTime.now().add(const Duration(days: 22)),
        location: 'Austin, TX',
        latitude: 30.2672,
        longitude: -97.7431,
        platform: Platform.googleDevelopers.displayName,
        ticketingUrl: 'https://developers.google.com/events/ai-summit',
        hasCallForPapers: true,
        cfpDeadline: DateTime.now().add(const Duration(days: 10)),
        organizer: 'Google AI',
        tags: ['AI', 'Machine Learning', 'Data Science'],
      ),
      TechEvent(
        id: '4',
        title: 'DevOps & Cloud Infrastructure Workshop',
        description: 'Hands-on workshop covering modern DevOps practices and cloud deployment.',
        date: DateTime.now().add(const Duration(days: 5)),
        location: 'Seattle, WA',
        latitude: 47.6062,
        longitude: -122.3321,
        platform: Platform.facebook.displayName,
        ticketingUrl: 'https://facebook.com/events/devops-workshop',
        hasCallForPapers: false,
        organizer: 'Seattle Tech Community',
        tags: ['DevOps', 'Cloud', 'Infrastructure', 'AWS'],
      ),
      TechEvent(
        id: '5',
        title: 'Web3 & Blockchain Developer Conference',
        description: 'Dive deep into blockchain development and Web3 technologies.',
        date: DateTime.now().add(const Duration(days: 30)),
        location: 'Miami, FL',
        latitude: 25.7617,
        longitude: -80.1918,
        platform: Platform.eventbrite.displayName,
        ticketingUrl: 'https://eventbrite.com/web3-blockchain-conf',
        hasCallForPapers: true,
        cfpDeadline: DateTime.now().add(const Duration(days: 14)),
        organizer: 'Web3 Foundation',
        tags: ['Blockchain', 'Web3', 'Cryptocurrency', 'DeFi'],
      ),
    ];
  }
}