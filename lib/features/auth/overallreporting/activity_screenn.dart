import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/RoleBasedPermission/SessionManager.dart';
import 'package:sem_group_new/features/auth/overallreporting/activity_card.dart';
import 'package:sem_group_new/features/auth/overallreporting/activity_date_helper.dart';
import 'package:sem_group_new/features/auth/overallreporting/activity_detail_screen.dart';
import 'package:sem_group_new/features/auth/overallreporting/activity_provider.dart';
import 'package:sem_group_new/features/auth/overallreporting/activity_state.dart';

class ActivityScreen extends ConsumerStatefulWidget {
  const ActivityScreen({super.key});

  @override
  ConsumerState<ActivityScreen> createState() =>
      _ActivityScreenState();
}

class _ActivityScreenState
    extends ConsumerState<ActivityScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {

      ref.read(activityProvider.notifier).loadActivities(
        token: SessionManager.token,
      );

    });
  }

  @override
  Widget build(BuildContext context) {

    final state = ref.watch(activityProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Overall Reporting"),
      ),

      body: _buildBody(state),
    );
  }

  Widget _buildBody(ActivityState state) {

    if (state.isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (state.error != null) {
      return Center(
        child: Text(state.error!),
      );
    }

    if (state.activities.isEmpty) {
      return const Center(
        child: Text(
          "No Activities Found",
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(activityProvider.notifier).loadActivities(
        token: SessionManager.token,
      ),
      child: ListView.builder(
      padding: const EdgeInsets.only(bottom: 20),
      itemCount: state.activities.length,
      itemBuilder: (context, index) {

        final activity = state.activities[index];

        final currentTitle =
        activityGroupTitle(activity.createdAt);

        bool showHeader = false;

        if (index == 0) {
          showHeader = true;
        } else {
          final previousTitle = activityGroupTitle(
            state.activities[index - 1].createdAt,
          );

          showHeader =
              currentTitle != previousTitle;
        }

        return Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            if (showHeader)

              Padding(
                padding: const EdgeInsets.fromLTRB(
                  18,
                  22,
                  18,
                  10,
                ),
                child: Text(
                  currentTitle,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),

            ActivityCard(
              activity: activity,
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (_) => ActivityDetailsSheet(
                    activity: activity,
                  ),
                );
              },
            ),
          ],
        );
      },
      ),
    );

  }
}