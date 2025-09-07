import 'package:flutter/material.dart';
import 'package:gatherings/models/tech_event.dart';
import 'package:gatherings/models/event_filter.dart';
import 'package:gatherings/services/event_service.dart';
import 'package:gatherings/widgets/event_card.dart';
import 'package:gatherings/widgets/filter_bottom_sheet.dart';

class EventListScreen extends StatefulWidget {
  const EventListScreen({super.key});

  @override
  State<EventListScreen> createState() => _EventListScreenState();
}

class _EventListScreenState extends State<EventListScreen> {
  List<TechEvent> _events = [];
  List<TechEvent> _filteredEvents = [];
  EventFilter _filter = EventFilter();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    try {
      final events = await EventService.loadEvents();
      setState(() {
        _events = events;
        _filteredEvents = EventService.filterEvents(events, _filter);
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _applyFilter(EventFilter filter) {
    setState(() {
      _filter = filter;
      _filteredEvents = EventService.filterEvents(_events, _filter);
    });
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => FilterBottomSheet(
        currentFilter: _filter,
        onApplyFilter: _applyFilter,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tech Events'),
        actions: [
          IconButton(
            icon: Icon(
              Icons.filter_list,
              color: _filter.isEmpty ? null : Theme.of(context).colorScheme.primary,
            ),
            onPressed: _showFilterSheet,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _filteredEvents.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.event_busy,
                        size: 64,
                        color: Theme.of(context).colorScheme.outline,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _filter.isEmpty ? 'No events found' : 'No events match your filters',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      if (!_filter.isEmpty) ...[
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: () => _applyFilter(EventFilter()),
                          child: const Text('Clear filters'),
                        ),
                      ],
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadEvents,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredEvents.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: EventCard(event: _filteredEvents[index]),
                      );
                    },
                  ),
                ),
    );
  }
}