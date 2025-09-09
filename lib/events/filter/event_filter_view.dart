import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gatherings/app/models/event_filter.dart';
import 'package:gatherings/app/widgets/event_filter/widgets/widgets.dart';
import 'package:gatherings/events/filter/state/event_filter_cubit.dart';

class EventFilterModalView extends StatelessWidget {
  const EventFilterModalView({
    required this.currentFilter,
    required this.onApplyFilter,
    super.key,
  });

  final EventFilter currentFilter;
  final Function(EventFilter) onApplyFilter;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EventFilterCubit>();
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.8,
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        EventFilterHeader(),
        Flexible(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Platform',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                EventPlatformsFilter(),
                const SizedBox(height: 24),
                Text(
                  'Call for Papers',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                EventCallForPapersFilter(),
                const SizedBox(height: 24),
                Text(
                  'Date Range',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: EventStartDateFilter()),
                    const SizedBox(width: 16),
                    Expanded(child: EventEndDateFilter()),
                  ],
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(24),
          child: ElevatedButton(
            onPressed: () {
              cubit.applyFilter(onApplyFilter);
              Navigator.of(context).pop();
            },
            child: const Text('Apply Filters'),
          ),
        ),
      ]),
    );
  }
}

class EventFilterHeader extends StatelessWidget {
  const EventFilterHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EventFilterCubit>();
    return Column(
      children: [
        Container(
          width: 40,
          height: 4,
          margin: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filter Events',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              TextButton(
                onPressed: cubit.clearFilters,
                child: const Text('Clear All'),
              ),
            ],
          ),
        ),
        const Divider(),
      ],
    );
  }
}
