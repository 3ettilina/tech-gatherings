import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gatherings/events/list/state/event_list_cubit.dart';
import 'package:gatherings/events/list/view/event_list_content.dart';

class EventListView extends StatelessWidget {
  const EventListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EventListCubit, EventListState>(
        builder: (context, state) {
      return switch (state) {
        EventListLoading() => const Center(child: CircularProgressIndicator()),
        EventListReady() => EventListContent(
            filteredEvents: state.filteredEvents,
            filter: state.filter,
          ),
        EventListError() => const Center(child: Text('Error loading events'))
      };
    });
  }
}
