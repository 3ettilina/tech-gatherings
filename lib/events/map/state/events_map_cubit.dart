import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gatherings/app/models/models.dart';
import 'package:gatherings/events/service/event_service.dart';

part 'events_map_state.dart';

class EventsMapCubit extends Cubit<EventsMapState> {
  EventsMapCubit({
    required EventService service,
  })  : _service = service,
        super(const EventsMapState(status: EventsMapStatus.loading)) {
    loadEvents();
  }

  final EventService _service;

  Future<void> loadEvents() async {
    try {
      final events = await _service.loadEvents();
      emit(state.copyWith(events: events, status: EventsMapStatus.ready));
    } catch (e) {
      emit(state.copyWith(status: EventsMapStatus.error));
    }
  }

  void selectEvent(TechEvent event) {
    emit(state.copyWith(selectedEvent: event));
  }

  void clearSelectedEvent() {
    emit(state.copyWith(selectedEvent: null));
  }
}
