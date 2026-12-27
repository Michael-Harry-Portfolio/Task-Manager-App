import 'package:flutter/material.dart';

class ProjectScreen extends StatefulWidget {
  const ProjectScreen({super.key});


@override 
State<ProjectScreen> createState() => _ProjectScreenState();

}

class _ProjectScreenState extends State<ProjectScreen> {
  final TextEditingController projectNameController = TextEditingController();
  final TextEditingController projectDescriptionController = TextEditingController();
 void showCreateProjectDialog() {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Create Project'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: projectNameController,
              decoration: const InputDecoration(
                labelText: 'Project Name',
                hintText: 'Enter project name',
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: projectDescriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'What is this project about?',
                alignLabelWithHint: true,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              projectNameController.clear();
              projectDescriptionController.clear();
            },
            child: const Text('Cancel'),
          ),

          ElevatedButton(
            onPressed: () {
              final projectName =
                  projectNameController.text.trim();

              if (projectName.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please enter a project name.'),
                  ),
                );
                return;
              }

              // Project creation logic will go here.
            },
            child: const Text('Create'),
          ),
        ],
      );
    },
  );
}

  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Projects'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your Projects',
                style: Theme.of(context).textTheme.headlineMedium, 
              ),
              const SizedBox(height: 8),
              Text(
                'Organize your tasks into manageable projects.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const SizedBox(height: 24),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    
                    
                    
                    
                    
                    // Project creation will go here
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Create Project'),
                ),
              ),
             const SizedBox(height: 32),

             Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.folder_open_outlined,
                      size: 64,
                      color: Theme.of(context)
                      .colorScheme
                      .primary
                      .withValues(alpha: 0.6),
        
                    ),
                    const SizedBox(height: 16),

                    Text(
                      'Create your first project to get organized.',
                       textAlign: TextAlign.center,
                       style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
           ),
          ],
          ),
