import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gatherings/app/models/models.dart';

part 'event_filter_state.dart';

class EventFilterCubit extends Cubit<EventFilterState> {
  EventFilterCubit({
    EventFilter? filter,
  }) : super(EventFilterState(
          selectedPlatform: filter?.platform,
          hasCallForPapers: filter?.hasCallForPapers,
          startDate: filter?.startDate,
          endDate: filter?.endDate,
        ));

  void selectPlatform(EventPlatform? platform) {
    emit(state.copyWith(selectedPlatform: platform));
  }

  void selectHasCallForPapers(bool? hasCallForPapers) {
    emit(state.copyWith(hasCallForPapers: hasCallForPapers));
  }

  void selectStartDate(DateTime? date) {
    emit(state.copyWith(startDate: date));
  }

  void selectEndDate(DateTime? date) {
    emit(state.copyWith(endDate: date));
  }

  void applyFilter(Function(EventFilter) onApplyFilter) {
    onApplyFilter(state.eventFilter);
  }

  void clearFilters() {
    emit(
      EventFilterState(
        selectedPlatform: null,
        hasCallForPapers: null,
        startDate: null,
        endDate: null,
      ),
    );
  }
}
