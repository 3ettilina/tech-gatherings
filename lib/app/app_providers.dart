import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gatherings/events/list/state/event_list_cubit.dart';
import 'package:gatherings/events/service/event_service.dart';

class AppProviders extends StatelessWidget {
  const AppProviders({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppRepositoryProviders(
      child: AppStateProviders(child: child),
    );
  }
}

class AppRepositoryProviders extends StatelessWidget {
  const AppRepositoryProviders({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (ctx) => EventService()),
      ],
      child: child,
    );
  }
}

class AppStateProviders extends StatelessWidget {
  const AppStateProviders({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final eventService = context.read<EventService>();
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (ctx) => EventListCubit(service: eventService))
      ],
      child: child,
    );
  }
}
