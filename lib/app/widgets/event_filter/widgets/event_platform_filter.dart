import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gatherings/app/models/event_platform.dart';
import 'package:gatherings/events/filter/state/event_filter_cubit.dart';

class EventPlatformsFilter extends StatelessWidget {
  const EventPlatformsFilter({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EventFilterCubit>();
    return BlocBuilder<EventFilterCubit, EventFilterState>(
      builder: (context, state) {
        return DropdownButtonFormField<EventPlatform?>(
          value: state.selectedPlatform,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: 'All platforms',
          ),
          items: [
            const DropdownMenuItem<EventPlatform?>(
              value: null,
              child: Text('All platforms'),
            ),
            ...EventPlatform.values.map((platform) => DropdownMenuItem(
                  value: platform,
                  child: Text(platform.displayName),
                )),
          ],
          onChanged: cubit.selectPlatform,
        );
      },
    );
  }
}
