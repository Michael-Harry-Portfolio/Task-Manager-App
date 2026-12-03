
import 'package:flutter/material.dart';
import 'package:task_manager_app/features/auth/screens/auth_gate.dart';
import 'package:task_manager_app/features/auth/services/auth_service.dart';
import 'package:task_manager_app/features/focus_timer/services/focus_stats_service.dart';
import 'package:task_manager_app/core/theme/app_theme.dart';
import 'package:task_manager_app/features/focus_timer/focus_timer_screen.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<Map<String, dynamic>> tasks = [
    {'title': 'Task 1', 'completed': false},
    {'title': 'Task 2', 'completed': true},
    {'title': 'Task 3', 'completed': false},
    {'title': 'Task 4', 'completed': true},
    {'title': 'Task 5', 'completed': false},
  ];

  int completedFocusSessions = 0;
  int totalFocusMinutes = 0;
  bool isLoadingFocusStats = true;

  int get completedTasksCount {
    return tasks.where((task) => task['completed'] == true).length;
  }

  Future<void> handleLogout() async {
    await AuthService.logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const AuthGate(),
      ),
      (route) => false,
    );
  }

  Future<void> loadFocusStatus() async {
    try {
      final stats = await FocusStatsService.getStats();

      if (!mounted) return;

      setState(() {
        completedFocusSessions = stats['completed_sessions']!;
        totalFocusMinutes = stats['total_focus_minutes']!;
        isLoadingFocusStats = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        isLoadingFocusStats = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to load focus statistics.'),
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    loadFocusStatus();
  }

  @override
  Widget build(BuildContext context) {
    final totalTasks = tasks.length;
    final progress =
        totalTasks == 0 ? 0.0 : completedTasksCount / totalTasks;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Get it done',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  IconButton(
                    onPressed: handleLogout,
                    icon: const Icon(Icons.logout),
                    tooltip: 'Log out',
                  ),
                ],
              ),

              const SizedBox(height: 8),

              Text(
                'Objectives',
                style: Theme.of(context).textTheme.headlineSmall,
              ),

              // Today's Tasks Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Today's Tasks",
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      ...tasks.map((task) {
                        return CheckboxListTile(
                          title: Text(task['title'] as String),
                          value: task['completed'] as bool,
                          onChanged: (bool? value) {
                            setState(() {
                              task['completed'] = value ?? false;
                            });
                          },
                        );
                      }),
                    ],
                  ),
                ),
              ),

              // Task Progress Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Completed',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text(
                            '$completedTasksCount of $totalTasks tasks completed',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: progress,
                      ),
                    ],
                  ),
                ),
              ),

              // Focus Statistics Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Focus Statistics',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      if (isLoadingFocusStats)
                        const Center(
                          child: CircularProgressIndicator(),
                        )
                      else
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  const Icon(
                                    Icons.track_changes,
                                    size: 30,
                                    color: Color(0xFF176B40),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '$completedFocusSessions',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineMedium,
                                  ),
                                  const Text(
                                    'Completed Sessions',
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  const Icon(
                                    Icons.access_time,
                                    size: 30,
                                    color: Color(0xFF535F98),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '$totalFocusMinutes',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineMedium,
                                  ),
                                  const Text(
                                    'Focus Minutes',
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            // App Tiles
Row(
  children: [
    // Focus Timer Tile
    Expanded(
      child: AspectRatio(
        aspectRatio: 1,
        child: 
        Card(
          color: AppTheme.focusTileColor,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FocusTimerScreen(),
                ),
              );

              loadFocusStatus();  // retrieves latest focus-session stats from backend
            },
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.timer_outlined,
                    size: 32,
                    color: AppTheme.focusIconColor,
                  ),
                  const Spacer(),
                  Text(
                    'Focus Timer',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Set a timer for your focus session',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),

    const SizedBox(width: 12.0),

    // Projects Tile
    Expanded(
      child: AspectRatio(
        aspectRatio: 1,
        child: Card(
          color: AppTheme.projectsTileColor,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Projects selected'),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.folder_outlined,
                    size: 32,
                    color: AppTheme.projectsIconColor,
                  ),
                  const Spacer(),
                  Text(
                    'Projects',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Manage your projects',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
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
    );
  }
}
