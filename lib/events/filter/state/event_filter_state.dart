part of 'event_filter_cubit.dart';

class EventFilterState extends Equatable {
  const EventFilterState({
    this.selectedPlatform,
    this.hasCallForPapers,
    this.startDate,
    this.endDate,
  });

  final EventPlatform? selectedPlatform;
  final bool? hasCallForPapers;
  final DateTime? startDate;
  final DateTime? endDate;

  EventFilterState copyWith({
    EventPlatform? selectedPlatform,
    bool? hasCallForPapers,
    DateTime? startDate,
    DateTime? endDate,
  }) =>
      EventFilterState(
        selectedPlatform: selectedPlatform ?? this.selectedPlatform,
        hasCallForPapers: hasCallForPapers ?? this.hasCallForPapers,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
      );

  EventFilter get eventFilter => EventFilter(
        platform: selectedPlatform,
        hasCallForPapers: hasCallForPapers,
        startDate: startDate,
        endDate: endDate,
      );

  @override
  List<Object?> get props => [
        selectedPlatform,
        hasCallForPapers,
        startDate,
        endDate,
      ];
}
