part of 'events_map_cubit.dart';

enum EventsMapStatus {
  loading,
  ready,
  error,
}

class EventsMapState extends Equatable {
  const EventsMapState({
    required this.status,
    this.events = const <TechEvent>[],
    this.selectedEvent,
  });

  final List<TechEvent> events;
  final TechEvent? selectedEvent;
  final EventsMapStatus status;

  EventsMapState copyWith({
    List<TechEvent>? events,
    TechEvent? selectedEvent,
    EventsMapStatus? status,
  }) =>
      EventsMapState(
        events: events ?? this.events,
        selectedEvent: selectedEvent ?? this.selectedEvent,
        status: status ?? this.status,
      );

  @override
  List<Object?> get props => [events, selectedEvent, status];
}
