import 'package:flutter/material.dart';
import 'package:projeto/models/course.dart';
import 'package:projeto/state/app_state.dart';
import 'package:projeto/widgets/code_block.dart';

/// Lessons are pages: swipe left/right or use the bottom buttons.
class LessonScreen extends StatefulWidget {
  const LessonScreen({super.key, required this.course, this.initialIndex = 0});

  final Course course;
  final int initialIndex;

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  late final PageController _pages = PageController(initialPage: widget.initialIndex);
  late int _index = widget.initialIndex;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _go(int page) => _pages.animateToPage(
        page,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );

  @override
  Widget build(BuildContext context) {
    final course = widget.course;
    final app = AppScope.of(context);
    final isFirst = _index == 0;
    final isLast = _index == course.lessons.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: Text('${course.name}  ${_index + 1}/${course.lessons.length}'),
      ),
      body: PageView.builder(
        controller: _pages,
        itemCount: course.lessons.length,
        onPageChanged: (i) => setState(() => _index = i),
        itemBuilder: (context, i) => _LessonPage(course: course, index: i),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: isFirst ? null : () => _go(_index - 1),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Anterior'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  iconAlignment: IconAlignment.end,
                  onPressed: () {
                    app.markDone(course.id, _index);
                    if (isLast) {
                      Navigator.pop(context);
                    } else {
                      _go(_index + 1);
                    }
                  },
                  icon: Icon(isLast ? Icons.flag : Icons.arrow_forward),
                  label: Text(isLast ? 'Concluir' : 'Próximo'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LessonPage extends StatelessWidget {
  const _LessonPage({required this.course, required this.index});

  final Course course;
  final int index;

  @override
  Widget build(BuildContext context) {
    final lesson = course.lessons[index];
    final app = AppScope.of(context);
    final isDone = app.isDone(course.id, index);
    final text = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(lesson.title, style: text.headlineSmall),
          const SizedBox(height: 12),
          Text(lesson.body, style: text.bodyLarge),
          const SizedBox(height: 20),
          Text('Exemplo', style: text.titleMedium),
          const SizedBox(height: 8),
          CodeBlock(code: lesson.code, language: course.codeLanguage),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: () => app.toggle(course.id, index),
            icon: Icon(isDone ? Icons.check_circle : Icons.check_circle_outline),
            label: Text(isDone ? 'Lição concluída' : 'Marcar como concluída'),
          ),
        ],
      ),
    );
  }
}
