import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gatherings/events/filter/state/event_filter_cubit.dart';

class EventCallForPapersFilter extends StatelessWidget {
  const EventCallForPapersFilter({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EventFilterCubit>();
    return BlocBuilder<EventFilterCubit, EventFilterState>(
      builder: (context, state) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<bool?>(
              title: const Text('All events'),
              value: null,
              groupValue: state.hasCallForPapers,
              onChanged: cubit.selectHasCallForPapers,
            ),
            RadioListTile<bool?>(
              title: const Text('Only events with CFP'),
              value: true,
              groupValue: state.hasCallForPapers,
              onChanged: cubit.selectHasCallForPapers,
            ),
            RadioListTile<bool?>(
              title: const Text('Only events without CFP'),
              value: false,
              groupValue: state.hasCallForPapers,
              onChanged: cubit.selectHasCallForPapers,
            ),
          ],
        );
      },
    );
  }
}
