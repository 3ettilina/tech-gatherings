# Tech Events App - Architecture Plan

## Core Features
1. **Event Creation** - Create tech events with ticketing platform links (Google Auth required)
2. **Event Discovery** - List and map view of all events with filtering
3. **Call for Papers (CFP)** - Filter events by active CFP status for speakers
4. **Authentication** - Google Sign-In for event creation only

## Technical Implementation

### Data Models
- `TechEvent` - Core event model with platform integration
- `User` - Simple user model for authentication
- `EventFilter` - Filter criteria for events

### Key Screens
1. `HomePage` - Main dashboard with navigation tabs
2. `EventListScreen` - List view with filters
3. `EventMapScreen` - Map view of events 
4. `CreateEventScreen` - Event creation (auth required)
5. `EventDetailsScreen` - Full event information
6. `AuthScreen` - Google Sign-In

### Data Storage
- Local storage using shared_preferences for events and user data
- Sample events data for demonstration

### Key Dependencies
- google_sign_in: Google authentication
- geolocator: Location services for map
- url_launcher: Open ticketing platform links
- shared_preferences: Local data persistence

### Navigation Structure
- Bottom navigation: Events List | Map | Create Event
- Modal screens for auth and event details

## MVP Scope
- Create and store events locally
- View events in list and map format
- Basic filtering by platform and CFP status
- Google authentication for event creation
- Deep links to external ticketing platforms