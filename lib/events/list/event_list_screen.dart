import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gatherings/events/filter/event_filter_view.dart';
import 'package:gatherings/events/filter/state/event_filter_cubit.dart';
import 'package:gatherings/events/list/state/event_list_cubit.dart';
import 'package:gatherings/events/list/view/event_list_view.dart';

class EventListScreen extends StatelessWidget {
  const EventListScreen({super.key});

  void _showFilterSheet(BuildContext context) {
    final cubit = context.read<EventListCubit>();
    final filter = cubit.state.filter;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => BlocProvider(
        create: (_) => EventFilterCubit(),
        child: EventFilterModalView(
          currentFilter: filter,
          onApplyFilter: cubit.applyFilter,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EventListCubit>();
    return BlocProvider(
      create: (_) => EventFilterCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tech Events'),
          actions: [
            IconButton(
              icon: Icon(
                Icons.filter_list,
                color: Theme.of(context).colorScheme.primary,
              ),
              onPressed: () => _showFilterSheet(context),
            ),
          ],
        ),
        body: RefreshIndicator(
          onRefresh: cubit.loadEvents,
          child: EventListView(),
        ),
      ),
    );
  }
}
