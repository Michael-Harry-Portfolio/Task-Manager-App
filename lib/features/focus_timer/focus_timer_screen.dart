import 'package:flutter/material.dart';
import 'dart:async';
import 'package:task_manager_app/features/focus_timer/services/focus_session_service.dart';

class FocusTimerScreen extends StatefulWidget {
  const FocusTimerScreen({super.key});

  @override
  State<FocusTimerScreen> createState() => _FocusTimerScreenState();
}

class _FocusTimerScreenState extends State<FocusTimerScreen> {
  Timer? countdownTimer;
  final Map<String, int> focusPresets = {
    '25 / 5': 25,
    '45 / 10': 45,
    '50 / 10': 50,
  };
  // Available break durations
  final Map<String,  int> breakPresets = {
    '25 / 5': 5,
    '45 / 10': 10,
    '50 / 10': 10,
  };

  // Current selection
  String selectedPreset = '25 / 5';

  // Custom session durations
  int customFocusMinutes = 25;
  int customBreakMinutes = 5;

  // Timer state
  int remainingSeconds = 25 * 60;
  bool isRunning = false;
  bool isBreakSession = false;
  int completedSessions = 0;
  int totalFocusMinutes = 0;

int getCurrentDuration() {
  if (selectedPreset == 'Custom'){
    return isBreakSession
        ? customBreakMinutes * 60
        : customFocusMinutes * 60;
  }
if (isBreakSession){
return breakPresets[selectedPreset]! * 60;
}
 return focusPresets[selectedPreset]! * 60;
}

void startTimer() {
  if (isRunning || remainingSeconds <= 0) return;

  setState(() {
    isRunning = true;
  });

  countdownTimer = Timer.periodic(
    const Duration(seconds: 1),
    (timer) {
      if (remainingSeconds <= 1) {
        if (!isBreakSession) {
          final sessionMinutes = getCurrentDuration() ~/ 60;

          saveCompletedSession(sessionMinutes);

          setState(() {
            remainingSeconds = 0;
            completedSessions++;
            totalFocusMinutes += sessionMinutes;

            isBreakSession = true;
            remainingSeconds = getCurrentDuration();
          });
        } else {
          setState(() {
            timer.cancel();
            isBreakSession = false;
            isRunning = false;
            remainingSeconds = getCurrentDuration();
          });
        }
      } else {
        setState(() {
          remainingSeconds--;
        });
      }
    },
  );
}

Future<void> saveCompletedSession(int minutes) async {
  try {
    await FocusSessionService.saveSession(
      focusMinutes: minutes,
    );
  } catch (error) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Could not save focus session: $error'),
      ),
    );
  }
}
    

double get timerProgress {
  return remainingSeconds / getCurrentDuration();
}

  

@override 
void dispose() {
  countdownTimer?.cancel();
  super.dispose();
}
void pauseTimer() {
  countdownTimer?.cancel();
  setState(() {
    isRunning = false;
  });
}

void resetTimer() {
  countdownTimer?.cancel();

  setState(() {
   isRunning = false;
   isBreakSession = false; 
   remainingSeconds = getCurrentDuration();
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Focus Timer'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SingleChildScrollView(
          child: Column(
         crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
        const Text(
          'Choose your focus session',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 16),

        SegmentedButton<String>(
          segments: const [
            ButtonSegment(
              value: '25 / 5',
              label: Text('25 / 5'),
            ),
            ButtonSegment(
              value: '45 / 10',
              label: Text('45 / 10'),
            ),
            ButtonSegment(
              value: '50 / 10',
              label: Text('50 / 10'),
            ),
            ButtonSegment(
              value:'Custom',
              label: Text('Custom'),
            ),
          ],
          selected: {selectedPreset},
          onSelectionChanged: (newSelection) {
           if (isRunning) return;
            setState(() {
              selectedPreset = newSelection.first;
              isBreakSession = false;
              remainingSeconds = getCurrentDuration();
              });
          },
        ),
         
         if (selectedPreset == 'Custom') ...[
  const Text(
    'Focus Duration',
    style: TextStyle(fontWeight: FontWeight.bold),
  ),

  Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      IconButton(
        onPressed: customFocusMinutes > 1
            ? () {
                setState(() {
                  customFocusMinutes--;
                  if (!isBreakSession) {
                    remainingSeconds = getCurrentDuration();
                  }
                });
              }
            : null,
        icon: const Icon(Icons.remove_circle_outline),
      ),

      Text('$customFocusMinutes minutes'),

      IconButton(
        onPressed: customFocusMinutes < 120
            ? () {
                setState(() {
                  customFocusMinutes++;
                  if (!isBreakSession) {
                    remainingSeconds = getCurrentDuration();
                  }
                });
              }
            : null,
        icon: const Icon(Icons.add_circle_outline),
      ),
    ],
  ),

  const Text(
    'Break Duration',
    style: TextStyle(fontWeight: FontWeight.bold),
  ),

  Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      IconButton(
        onPressed: customBreakMinutes > 1
            ? () {
                setState(() {
                  customBreakMinutes--;
                  if (isBreakSession) {
                    remainingSeconds = getCurrentDuration();
                  }
                });
              }
            : null,
        icon: const Icon(Icons.remove_circle_outline),
      ),

      Text('$customBreakMinutes minutes'),

      IconButton(
        onPressed: customBreakMinutes < 60
            ? () {
                setState(() {
                  customBreakMinutes++;
                  if (isBreakSession) {
                    remainingSeconds = getCurrentDuration();
                  }
                });
              }
            : null,
        icon: const Icon(Icons.add_circle_outline),
      ),
    ],
  ),
],
         
         const SizedBox(height: 40),
         Center(
          child: Text(
            isBreakSession ? 'Break Time' : 'Focus Time',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        const SizedBox(height: 12),

         Center(
         child: SizedBox(
         width: 240,
         height: 240,
         child: Stack(
        alignment: Alignment.center,
       children: [
        SizedBox(
          width: 240,
          height: 240,
          child: CircularProgressIndicator(
            value: timerProgress,
            strokeWidth: 12,
            backgroundColor: Colors.grey.shade300,
            valueColor: const AlwaysStoppedAnimation<Color>(
              Color(0xFF0A714E),
            ),
          ),
        ),

        Text(
          '${(remainingSeconds ~/ 60).toString().padLeft(2, '0')}:'
          '${(remainingSeconds % 60).toString().padLeft(2, '0')}',
          style: const TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  ),
),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: isRunning ? pauseTimer : startTimer,
            child:  Text(
              isRunning 
              ? 'Pause' 
              : remainingSeconds < getCurrentDuration()
              ? 'Resume'
              : (isBreakSession ? 'Start Break' : 'Start Focus'),
            ),
          ),
        const SizedBox(height: 12),

        OutlinedButton(
          onPressed: resetTimer,
          child: const Text('Reset'),
        ),

        const SizedBox(height: 24),
       Row(
        children: [
          Expanded(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Icon(
                      Icons.track_changes,
                      size: 30,
                      color: Color(0xFF176B40),
                    ),
                    const SizedBox (height: 12),
                    Text(
                      '$completedSessions',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'Completed Sessions',
                      textAlign: TextAlign.center,
                    ),
                  ],
                  ),

              ),
            ),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 30,
                      color: Color(0xFF535F98),
                    ),
                    const SizedBox (height: 12),
                    Text(
                      '$totalFocusMinutes',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                      ),
                      const Text('Focus Minutes',
                      textAlign: TextAlign.center,
                      ),
                  ],
               
                ),
              ),
            ),
          ),
        ]
       )
      ],
    ),
  ),
), 
      ),
    );
  }
}