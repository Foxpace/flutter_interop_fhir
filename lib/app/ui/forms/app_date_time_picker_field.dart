import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AppDateTimePickerField extends StatelessWidget {
  const AppDateTimePickerField({
    required this.labelText,
    required this.value,
    required this.onChanged,
    this.firstDate,
    this.lastDate,
    this.format,
    super.key,
  });

  final String labelText;
  final DateTime value;
  final ValueChanged<DateTime> onChanged;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final DateFormat? format;

  static final _defaultFormat = DateFormat('d MMM yyyy, HH:mm');

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: () => _pickDateTime(context),
    borderRadius: BorderRadius.circular(12),
    child: InputDecorator(
      decoration: InputDecoration(
        labelText: labelText,
        border: const OutlineInputBorder(),
        suffixIcon: const Icon(Icons.calendar_today_outlined),
      ),
      child: Text(
        (format ?? _defaultFormat).format(value),
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    ),
  );

  Future<void> _pickDateTime(BuildContext context) async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: value,
      firstDate: firstDate ?? DateTime(2000),
      lastDate: lastDate ?? DateTime.now().add(const Duration(days: 1)),
    );
    if (selectedDate == null || !context.mounted) {
      return;
    }

    final selectedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(value),
    );
    if (selectedTime == null || !context.mounted) {
      return;
    }

    onChanged(
      DateTime(
        selectedDate.year,
        selectedDate.month,
        selectedDate.day,
        selectedTime.hour,
        selectedTime.minute,
      ),
    );
  }
}
