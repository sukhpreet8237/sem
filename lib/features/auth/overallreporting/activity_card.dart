import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sem_group_new/features/auth/overallreporting/activity_model.dart';
import 'package:sem_group_new/features/auth/overallreporting/module_ixon.dart';


class ActivityCard extends StatelessWidget {
  final ActivityModel activity;
  final VoidCallback? onTap;

  const ActivityCard({
    super.key,
    required this.activity,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final activityDate = activity.createdAt;

    String dateLabel;

    if (activityDate.year == now.year &&
        activityDate.month == now.month &&
        activityDate.day == now.day) {
      dateLabel = "Today";
    } else if (activityDate.year == now.year &&
        activityDate.month == now.month &&
        activityDate.day == now.day - 1) {
      dateLabel = "Yesterday";
    } else {
      dateLabel = DateFormat("dd MMM yyyy").format(activityDate);
    }

    final time = DateFormat("hh:mm a").format(activityDate);
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              Row(
                children: [

                  _ActionChip(
                    action: activity.action,
                  ),

                  const Spacer(),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [

              Text(
                dateLabel,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                time,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
                ],
              ),

              const SizedBox(height: 16),

              Text(
                activity.description,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),

              const SizedBox(height: 6),

              Row(
                children: [

                  ModuleIcon(
                    module: activity.module,
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [

                        Text(
                          activity.module,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          activity.description,
                          style: TextStyle(
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const Divider(height: 28),

              Row(
                children: [

                  const CircleAvatar(
                    radius: 18,
                    child: Icon(Icons.person),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [

                        Text(
                          activity.user.fullName,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        Text(
                          activity.user.role,
                          style: const TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class _ActionChip extends StatelessWidget {
  final String action;

  const _ActionChip({
    required this.action,
  });

  @override
  Widget build(BuildContext context) {
    late Color color;
    late IconData icon;
    late String text;

    switch (action.toUpperCase()) {
      case "CREATE":
        color = Colors.green;
        icon = Icons.add_circle_outline;
        text = "CREATE";
        break;

      case "UPDATE":
        color = Colors.blue;
        icon = Icons.edit_outlined;
        text = "UPDATE";
        break;

      case "DELETE":
        color = Colors.red;
        icon = Icons.delete_outline;
        text = "DELETE";
        break;

      default:
        color = Colors.grey;
        icon = Icons.info_outline;
        text = action;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(.12),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: color.withOpacity(.35),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [

          Icon(
            icon,
            color: color,
            size: 18,
          ),

          const SizedBox(width: 6),

          Text(
            text,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              letterSpacing: .4,
            ),
          ),
        ],
      ),
    );
  }
}