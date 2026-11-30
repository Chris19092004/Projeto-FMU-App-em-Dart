import 'package:flutter/material.dart';
import 'package:projeto/data/courses_data.dart';
import 'package:projeto/screens/course_screen.dart';
import 'package:projeto/screens/courses_screen.dart';
import 'package:projeto/state/app_state.dart';

/// Main screen with bottom tabs: Cursos, Progresso and Perfil.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  static const _titles = ['DevSchool', 'Meu progresso', 'Meu perfil'];
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_tab])),
      body: IndexedStack(
        index: _tab,
        children: const [CoursesTab(), ProgressTab(), ProfileTab()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Cursos',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Progresso',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}

class ProgressTab extends StatelessWidget {
  const ProgressTab({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final total = courses.fold<int>(0, (sum, c) => sum + c.lessons.length);
    final done = courses.fold<int>(0, (sum, c) => sum + app.doneCount(c));

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SizedBox(height: 8),
        Center(
          child: SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: total == 0 ? 0 : done / total,
                  strokeWidth: 10,
                ),
                Center(
                  child: Text('$done/$total',
                      style: Theme.of(context).textTheme.headlineSmall),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Center(child: Text('lições concluídas')),
        const SizedBox(height: 24),
        for (final c in courses)
          ListTile(
            leading: CircleAvatar(
              backgroundColor: c.color.withValues(alpha: 0.15),
              child: Icon(c.icon, color: c.color),
            ),
            title: Text(c.name),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: LinearProgressIndicator(
                value: c.lessons.isEmpty ? 0 : app.doneCount(c) / c.lessons.length,
              ),
            ),
            trailing: Text('${app.doneCount(c)}/${c.lessons.length}'),
            onTap: () => openCourse(context, c),
          ),
      ],
    );
  }
}

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final app = AppScope.of(context);
    final user = app.user;
    if (user == null) return const SizedBox.shrink();
    final text = Theme.of(context).textTheme;
    final total = courses.fold<int>(0, (sum, c) => sum + c.lessons.length);
    final done = courses.fold<int>(0, (sum, c) => sum + app.doneCount(c));

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SizedBox(height: 16),
        Center(
          child: CircleAvatar(
            radius: 40,
            child: Text(
              user.name.isEmpty ? '?' : user.name[0].toUpperCase(),
              style: text.headlineMedium,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Center(child: Text(user.name, style: text.titleLarge)),
        Center(child: Text(user.email)),
        const SizedBox(height: 24),
        ListTile(
          leading: const Icon(Icons.school_outlined),
          title: const Text('Lições concluídas'),
          trailing: Text('$done/$total'),
        ),
        const Divider(),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: app.logout,
          icon: const Icon(Icons.logout),
          label: const Text('Sair'),
        ),
        const SizedBox(height: 12),
        Text(
          'Sua conta e seu progresso ficam salvos neste aparelho.',
          textAlign: TextAlign.center,
          style: text.bodySmall,
        ),
      ],
    );
  }
}
