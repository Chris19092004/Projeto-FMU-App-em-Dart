import 'package:flutter/material.dart';
import 'package:projeto/models/course.dart';
import 'package:projeto/screens/lesson_screen.dart';
import 'package:projeto/state/app_state.dart';

void openCourse(BuildContext context, Course course) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => CourseScreen(course: course)),
  );
}

/// Table of contents for one language.
class CourseScreen extends StatelessWidget {
  const CourseScreen({super.key, required this.course});

  final Course course;

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final scheme = Theme.of(context).colorScheme;
    final total = course.lessons.length;
    final done = app.doneCount(course);

    return Scaffold(
      appBar: AppBar(title: Text('Tutorial de ${course.name}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(course.tagline, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          LinearProgressIndicator(value: total == 0 ? 0 : done / total),
          const SizedBox(height: 4),
          Text('$done de $total lições concluídas'),
          const SizedBox(height: 16),
          for (var i = 0; i < total; i++)
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: app.isDone(course.id, i) ? scheme.primary : null,
                  foregroundColor: app.isDone(course.id, i) ? scheme.onPrimary : null,
                  child: app.isDone(course.id, i)
                      ? const Icon(Icons.check)
                      : Text('${i + 1}'),
                ),
                title: Text(course.lessons[i].title),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LessonScreen(course: course, initialIndex: i),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
