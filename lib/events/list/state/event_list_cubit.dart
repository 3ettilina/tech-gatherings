import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gatherings/app/models/models.dart';
import 'package:gatherings/events/service/event_service.dart';

part 'event_list_state.dart';

class EventListCubit extends Cubit<EventListState> {
  EventListCubit({required EventService service})
      : _service = service,
        super(EventListLoading()) {
    loadEvents();
  }

  final EventService _service;

  Future<void> loadEvents() async {
    try {
      final events = await _service.loadEvents();
      final filteredEvents = _service.filterEvents(events, EventFilter());
      emit(EventListReady(events: events, filteredEvents: filteredEvents));
    } catch (e) {
      emit(EventListError());
    }
  }

  Future<void> addEvent(TechEvent event) async {
    await _service.addEvent(event);

    // This is an enhancement from the base code as reloading
    // was not built in the Stateful implementation.
    await loadEvents();
  }

  void applyFilter(EventFilter filter) {
    final state = this.state as EventListReady;
    final filteredEvents = _service.filterEvents(state.events, filter);
    emit(
      EventListReady(
        events: state.events,
        filteredEvents: filteredEvents,
        filter: filter,
      ),
    );
  }

  void clearFilters() {
    final state = this.state as EventListReady;
    final filter = EventFilter();
    final filteredEvents = _service.filterEvents(state.events, filter);
    emit(
      EventListReady(
        events: state.events,
        filteredEvents: filteredEvents,
        filter: filter,
      ),
    );
  }
}
