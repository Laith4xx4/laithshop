import 'package:flutter/material.dart';

class CustomDateTimePicker extends StatelessWidget {
  final String labelText;
  final DateTime? initialDate;
  final TimeOfDay? initialTime;
  final ValueChanged<DateTime>? onDateSelected;
  final ValueChanged<TimeOfDay>? onTimeSelected;

  const CustomDateTimePicker({
    super.key,
    required this.labelText,
    this.initialDate,
    this.initialTime,
    this.onDateSelected,
    this.onTimeSelected,
  });

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (pickedDate != null && onDateSelected != null) {
      onDateSelected!(pickedDate);
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: initialTime ?? TimeOfDay.now(),
    );
    if (pickedTime != null && onTimeSelected != null) {
      onTimeSelected!(pickedTime);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(labelText, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => _selectDate(context),
                child: Text(
                  initialDate != null
                      ? '${initialDate!.day}/${initialDate!.month}/${initialDate!.year}'
                      : 'اختر التاريخ',
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                onPressed: () => _selectTime(context),
                child: Text(
                  initialTime != null
                      ? '${initialTime!.format(context)}'
                      : 'اختر الوقت',
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
