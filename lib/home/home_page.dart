import 'package:flutter/material.dart';
import 'package:gatherings/auth/service/auth_service.dart';
import 'package:gatherings/events/create/create_event_screen.dart';
import 'package:gatherings/events/list/event_list_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const EventListScreen(),
    const CreateEventScreen(),
  ];
  //const EventMapScreen(),

  @override
  void initState() {
    super.initState();
    AuthService.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens.map((sc) => SizedBox.expand(child: sc)).toList(),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.event),
            label: 'Events',
          ),
          /**
          NavigationDestination(
            icon: Icon(Icons.map),
            label: 'Map',
          ),**/
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            label: 'Create',
          ),
        ],
      ),
    );
  }
}
