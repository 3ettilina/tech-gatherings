import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gatherings/events/filter/state/event_filter_cubit.dart';

class EventEndDateFilter extends StatelessWidget {
  const EventEndDateFilter({super.key});

  Future<void> _selectEndDate(
    BuildContext context,
    DateTime? startDate,
    DateTime? endDate,
    Function(DateTime) onDateSelected,
  ) async {
    final date = await showDatePicker(
      context: context,
      initialDate: endDate ?? DateTime.now().add(const Duration(days: 30)),
      firstDate: startDate ?? DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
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
        final endDate = state.endDate;
        return InkWell(
          onTap: () => _selectEndDate(
            context,
            state.startDate,
            state.endDate,
            cubit.selectEndDate,
          ),
          child: InputDecorator(
            decoration: const InputDecoration(
              labelText: 'End Date',
              border: OutlineInputBorder(),
              suffixIcon: Icon(Icons.calendar_today),
            ),
            child: Text(
              endDate != null
                  ? '${endDate.day}/${endDate.month}/${endDate.year}'
                  : 'Any date',
            ),
          ),
        );
      },
    );
  }
}
