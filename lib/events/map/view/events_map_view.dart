import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gatherings/app/widgets/event_card.dart';
import 'package:gatherings/events/map/state/events_map_cubit.dart';

class EventsMapView extends StatelessWidget {
  const EventsMapView({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EventsMapCubit>();
    return BlocBuilder<EventsMapCubit, EventsMapState>(
        builder: (context, state) {
      return switch (state.status) {
        EventsMapStatus.loading =>
          const Center(child: CircularProgressIndicator()),
        EventsMapStatus.ready => Column(
            children: [
              // Placeholder for map view - in a real app, you'd use google_maps_flutter
              Expanded(
                flex: 2,
                child: Container(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  child: Stack(
                    children: [
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.map,
                              size: 64,
                              color: Theme.of(context).colorScheme.outline,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Interactive Map View',
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Events would appear as markers on the map',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color:
                                        Theme.of(context).colorScheme.outline,
                                  ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      // Simulate map markers as positioned containers
                      for (int i = 0; i < state.events.length && i < 3; i++)
                        Positioned(
                          left: 50.0 + (i * 80),
                          top: 100.0 + (i * 40),
                          child: GestureDetector(
                            onTap: () {
                              cubit.selectEvent(state.events[i]);
                            },
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: state.selectedEvent?.id ==
                                        state.events[i].id
                                    ? Theme.of(context).colorScheme.primary
                                    : Theme.of(context).colorScheme.surface,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: Theme.of(context).colorScheme.outline,
                                ),
                              ),
                              child: Icon(
                                Icons.location_on,
                                color: state.selectedEvent?.id ==
                                        state.events[i].id
                                    ? Theme.of(context).colorScheme.onPrimary
                                    : Theme.of(context).colorScheme.primary,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              if (state.selectedEvent != null)
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Selected Event',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              cubit.clearSelectedEvent();
                            },
                          ),
                        ],
                      ),
                      EventCard(event: state.selectedEvent!),
                    ],
                  ),
                ),
              // Events list
              Expanded(
                flex: 1,
                child: Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    border: Border(
                      top: BorderSide(
                        color: Theme.of(context).colorScheme.outline,
                      ),
                    ),
                  ),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: state.events.length,
                    itemBuilder: (context, index) {
                      final event = state.events[index];
                      return ListTile(
                        leading: Icon(
                          Icons.location_on,
                          color: state.selectedEvent?.id == event.id
                              ? Theme.of(context).colorScheme.primary
                              : null,
                        ),
                        title: Text(event.title),
                        subtitle: Text(event.location),
                        onTap: () {
                          cubit.selectEvent(event);
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        EventsMapStatus.error =>
          const Center(child: Text('Error loading events')),
      };
    });
  }
}
