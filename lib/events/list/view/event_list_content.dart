import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gatherings/app/models/models.dart';
import 'package:gatherings/app/widgets/event_card.dart';
import 'package:gatherings/events/list/state/event_list_cubit.dart';

class EventListContent extends StatelessWidget {
  const EventListContent({
    required this.filteredEvents,
    required this.filter,
    super.key,
  });

  final List<TechEvent> filteredEvents;
  final EventFilter filter;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EventListCubit>();
    if (filteredEvents.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.event_busy,
              size: 64,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 16),
            Text(
              filteredEvents.isEmpty
                  ? 'No events found'
                  : 'No events match your filters',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (!filter.isEmpty) ...[
              const SizedBox(height: 8),
              TextButton(
                onPressed: cubit.clearFilters,
                child: const Text('Clear filters'),
              ),
            ],
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredEvents.length,
      itemBuilder: (context, index) {
        final event = filteredEvents[index];
        return EventCard(event: event);
      },
    );
  }
}
