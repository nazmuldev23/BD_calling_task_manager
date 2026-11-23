
import 'package:flutter/material.dart';

class StatusButton extends StatelessWidget {
  final String selectedStatus;
  final ValueChanged<String> onChanged;

  const StatusButton({
    super.key,
    required this.selectedStatus,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final statuses = [
      {
        'title': 'Pending',
        'value': 'pending',
        'color': Colors.orange,
      },
      {
        'title': 'In Progress',
        'value': 'in_progress',
        'color': Colors.blue,
      },
      {
        'title': 'Completed',
        'value': 'completed',
        'color': Colors.green,
      },
    ];

    return Row(
      children: statuses.map((item) {
        final value = item['value'] as String;
        final color = item['color'] as Color;
        final isSelected = selectedStatus == value;

        return Expanded(
          child: GestureDetector(
            onTap: () => onChanged(value),
            child: Container(
              height: 45,
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(
                horizontal: 3,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? color.withOpacity(0.12)
                    : Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: isSelected
                      ? color
                      : Colors.grey.shade300,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isSelected
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: color,
                    size: 12,
                  ),
                  const SizedBox(height: 3),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      item['title'] as String,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: color,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
