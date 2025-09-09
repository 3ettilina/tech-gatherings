part of 'event_list_cubit.dart';

sealed class EventListState extends Equatable {
  const EventListState({
    this.filter = const EventFilter(),
  });

  final EventFilter filter;

  @override
  List<Object?> get props => [filter];
}

final class EventListLoading extends EventListState {}

final class EventListReady extends EventListState {
  const EventListReady({
    this.events = const <TechEvent>[],
    this.filteredEvents = const <TechEvent>[],
    super.filter,
  });

  final List<TechEvent> events;
  final List<TechEvent> filteredEvents;

  @override
  List<Object?> get props => [events, filteredEvents, super.filter];
}

final class EventListError extends EventListState {}
