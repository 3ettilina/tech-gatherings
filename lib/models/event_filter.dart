class EventFilter {
  final String? platform;
  final bool? hasCallForPapers;
  final List<String>? tags;
  final DateTime? startDate;
  final DateTime? endDate;

  EventFilter({
    this.platform,
    this.hasCallForPapers,
    this.tags,
    this.startDate,
    this.endDate,
  });

  EventFilter copyWith({
    String? platform,
    bool? hasCallForPapers,
    List<String>? tags,
    DateTime? startDate,
    DateTime? endDate,
  }) => EventFilter(
    platform: platform ?? this.platform,
    hasCallForPapers: hasCallForPapers ?? this.hasCallForPapers,
    tags: tags ?? this.tags,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
  );

  bool get isEmpty => 
    platform == null && 
    hasCallForPapers == null && 
    (tags == null || tags!.isEmpty) && 
    startDate == null && 
    endDate == null;
}