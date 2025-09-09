import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gatherings/events/map/state/events_map_cubit.dart';
import 'package:gatherings/events/map/view/events_map_view.dart';
import 'package:gatherings/events/service/event_service.dart';

class EventMapScreen extends StatelessWidget {
  const EventMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final eventService = context.read<EventService>();
    return Scaffold(
        appBar: AppBar(
          title: const Text('Events Map'),
        ),
        body: BlocProvider(
          create: (context) => EventsMapCubit(service: eventService),
          child: EventsMapView(),
        ));
  }
}
