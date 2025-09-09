import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gatherings/events/filter/state/event_filter_cubit.dart';

class EventStartDateFilter extends StatelessWidget {
  const EventStartDateFilter({super.key});

  Future<void> _selectStartDate(
    BuildContext context,
    DateTime? startDate,
    DateTime? endDate,
    Function(DateTime) onDateSelected,
  ) async {
    final date = await showDatePicker(
      context: context,
      initialDate: startDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: endDate ?? DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null) {
      onDateSelected(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<EventFilterCubit>();
    return BlocBuilder<EventFilterCubit, EventFilterState>(
      builder: (context, state) {
        final startDate = state.startDate;
        final endDate = state.endDate;
        return InkWell(
          onTap: () => _selectStartDate(
            context,
            startDate,
            endDate,
            cubit.selectStartDate,
          ),
          child: InputDecorator(
            decoration: const InputDecoration(
              labelText: 'Start Date',
              border: OutlineInputBorder(),
              suffixIcon: Icon(Icons.calendar_today),
            ),
            child: Text(
              startDate != null
                  ? '${startDate.day}/${startDate.month}/${startDate.year}'
                  : 'Any date',
            ),
          ),
        );
      },
    );
  }
}
