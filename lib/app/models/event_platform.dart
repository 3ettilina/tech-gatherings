/// Holds the type of event platform available in the app
enum EventPlatform {
  eventbrite('Eventbrite'),
  meetup('Meetup'),
  googleDevelopers('Google Developers Group'),
  facebook('Facebook Events'),
  luma('Luma'),
  other('Other');

  const EventPlatform(this.displayName);
  final String displayName;

  static EventPlatform fromName(String value) {
    switch (value) {
      case 'eventbrite':
        return EventPlatform.eventbrite;
      case 'meetup':
        return EventPlatform.meetup;
      case 'googleDevelopers':
        return EventPlatform.googleDevelopers;
      case 'facebook':
        return EventPlatform.facebook;
      case 'luma':
        return EventPlatform.luma;
      case 'other':
      default:
        return EventPlatform.other;
    }
  }
}
