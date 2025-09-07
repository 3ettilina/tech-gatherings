import 'package:flutter/material.dart';
import 'package:gatherings/models/event_filter.dart';
import 'package:gatherings/models/tech_event.dart';

class FilterBottomSheet extends StatefulWidget {
  final EventFilter currentFilter;
  final Function(EventFilter) onApplyFilter;

  const FilterBottomSheet({
    super.key,
    required this.currentFilter,
    required this.onApplyFilter,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late String? _selectedPlatform;
  late bool? _hasCallForPapers;
  late DateTime? _startDate;
  late DateTime? _endDate;

  @override
  void initState() {
    super.initState();
    _selectedPlatform = widget.currentFilter.platform;
    _hasCallForPapers = widget.currentFilter.hasCallForPapers;
    _startDate = widget.currentFilter.startDate;
    _endDate = widget.currentFilter.endDate;
  }

  Future<void> _selectStartDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _startDate ?? DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: _endDate ?? DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null) {
      setState(() {
        _startDate = date;
      });
    }
  }

  Future<void> _selectEndDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _endDate ?? DateTime.now().add(const Duration(days: 30)),
      firstDate: _startDate ?? DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null) {
      setState(() {
        _endDate = date;
      });
    }
  }

  void _applyFilter() {
    final filter = EventFilter(
      platform: _selectedPlatform,
      hasCallForPapers: _hasCallForPapers,
      startDate: _startDate,
      endDate: _endDate,
    );
    widget.onApplyFilter(filter);
    Navigator.of(context).pop();
  }

  void _clearFilters() {
    setState(() {
      _selectedPlatform = null;
      _hasCallForPapers = null;
      _startDate = null;
      _endDate = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filter Events',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                TextButton(
                  onPressed: _clearFilters,
                  child: const Text('Clear All'),
                ),
              ],
            ),
          ),
          
          const Divider(),
          
          // Filter options
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Platform filter
                  Text(
                    'Platform',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String?>(
                    value: _selectedPlatform,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'All platforms',
                    ),
                    items: [
                      const DropdownMenuItem<String?>(
                        value: null,
                        child: Text('All platforms'),
                      ),
                      ...Platform.values.map((platform) => DropdownMenuItem(
                        value: platform.displayName,
                        child: Text(platform.displayName),
                      )),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _selectedPlatform = value;
                      });
                    },
                  ),
                  const SizedBox(height: 24),
                  
                  // Call for Papers filter
                  Text(
                    'Call for Papers',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  Column(
                    children: [
                      RadioListTile<bool?>(
                        title: const Text('All events'),
                        value: null,
                        groupValue: _hasCallForPapers,
                        onChanged: (value) {
                          setState(() {
                            _hasCallForPapers = value;
                          });
                        },
                      ),
                      RadioListTile<bool?>(
                        title: const Text('Only events with CFP'),
                        value: true,
                        groupValue: _hasCallForPapers,
                        onChanged: (value) {
                          setState(() {
                            _hasCallForPapers = value;
                          });
                        },
                      ),
                      RadioListTile<bool?>(
                        title: const Text('Only events without CFP'),
                        value: false,
                        groupValue: _hasCallForPapers,
                        onChanged: (value) {
                          setState(() {
                            _hasCallForPapers = value;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  
                  // Date range filter
                  Text(
                    'Date Range',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: _selectStartDate,
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: 'Start Date',
                              border: OutlineInputBorder(),
                              suffixIcon: Icon(Icons.calendar_today),
                            ),
                            child: Text(
                              _startDate != null
                                  ? '${_startDate!.day}/${_startDate!.month}/${_startDate!.year}'
                                  : 'Any date',
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: InkWell(
                          onTap: _selectEndDate,
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: 'End Date',
                              border: OutlineInputBorder(),
                              suffixIcon: Icon(Icons.calendar_today),
                            ),
                            child: Text(
                              _endDate != null
                                  ? '${_endDate!.day}/${_endDate!.month}/${_endDate!.year}'
                                  : 'Any date',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          // Apply button
          Padding(
            padding: const EdgeInsets.all(24),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _applyFilter,
                child: const Text('Apply Filters'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}