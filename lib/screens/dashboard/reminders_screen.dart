import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  final List<Reminder> reminders = [
    Reminder(
      id: '1',
      vehicleId: '1',
      title: 'Engine Oil Change',
      dueDate: '15 May 2024',
      priority: 'High',
      isCompleted: false,
    ),
    Reminder(
      id: '2',
      vehicleId: '1',
      title: 'Insurance Renewal',
      dueDate: '20 Jun 2024',
      priority: 'Medium',
      isCompleted: false,
    ),
    Reminder(
      id: '3',
      vehicleId: '2',
      title: 'Pollution Test',
      dueDate: '30 Jun 2024',
      priority: 'Medium',
      isCompleted: false,
    ),
    Reminder(
      id: '4',
      vehicleId: '1',
      title: 'General Service',
      dueDate: '14 Jul 2024',
      priority: 'Low',
      isCompleted: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 600;
    final padding = isSmall ? 16.0 : 20.0;

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppTheme.darkBg,
        appBar: AppBar(
          title: Text('Reminders'),
          backgroundColor: AppTheme.darkBg,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(padding),
          child: Column(
            children: [
              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: reminders.length,
                separatorBuilder: (_, __) => SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return _ReminderCard(reminder: reminders[index]);
                },
              ),
              SizedBox(height: 24),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}

class _ReminderCard extends StatefulWidget {
  final Reminder reminder;

  const _ReminderCard({required this.reminder});

  @override
  State<_ReminderCard> createState() => _ReminderCardState();
}

class _ReminderCardState extends State<_ReminderCard> {
  late bool isCompleted;

  @override
  void initState() {
    super.initState();
    isCompleted = widget.reminder.isCompleted;
  }

  @override
  Widget build(BuildContext context) {
    Color priorityColor = widget.reminder.priority == 'High'
        ? AppTheme.dangerColor
        : widget.reminder.priority == 'Medium'
        ? AppTheme.warningColor
        : AppTheme.successColor;

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              setState(() => isCompleted = !isCompleted);
            },
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isCompleted
                      ? AppTheme.successColor
                      : AppTheme.borderColor,
                  width: 2,
                ),
                color: isCompleted ? AppTheme.successColor : Colors.transparent,
              ),
              child: isCompleted
                  ? Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.reminder.title,
                  style: AppTheme.bodyLarge.copyWith(
                    decoration: isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Due: ${widget.reminder.dueDate}',
                  style: AppTheme.bodySmall,
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: priorityColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              widget.reminder.priority,
              style: AppTheme.bodySmall.copyWith(
                color: priorityColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
