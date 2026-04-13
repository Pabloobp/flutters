import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class Achievement {
  final String title;
  final String description;
  final IconData icon;
  final int requiredTasks;
  bool isUnlocked;

  Achievement({
    required this.title,
    required this.description,
    required this.icon,
    required this.requiredTasks,
    this.isUnlocked = false,
  });
}

class Note {
  final String id;
  String title;
  String content;
  final DateTime createdAt;
  Color color;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.createdAt,
    required this.color,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _completedTasks = 0;
  int _totalPoints = 0;
  final List<Note> _notes = [];

  final List<Achievement> _achievements = [
    Achievement(
      title: '5 Tareas Completadas',
      description: 'Completa 5 tareas para desbloquear',
      icon: Icons.star_rounded,
      requiredTasks: 5,
    ),
    Achievement(
      title: '10 Tareas Completadas',
      description: 'Completa 10 tareas para desbloquear',
      icon: Icons.star_half_rounded,
      requiredTasks: 10,
    ),
    Achievement(
      title: 'Estudiante Dedicado',
      description: 'Completa 20 tareas para desbloquear',
      icon: Icons.emoji_events_rounded,
      requiredTasks: 20,
    ),
    Achievement(
      title: 'Racha de 7 días',
      description: 'Usa la app 7 días seguidos',
      icon: Icons.local_fire_department_rounded,
      requiredTasks: 0,
    ),
  ];

  void _addTask() {
    setState(() {
      _completedTasks++;
      _totalPoints += 10;
      for (final achievement in _achievements) {
        if (!achievement.isUnlocked &&
            achievement.requiredTasks > 0 &&
            _completedTasks >= achievement.requiredTasks) {
          achievement.isUnlocked = true;
          _showAchievementUnlocked(achievement);
        }
      }
    });
  }

  void _showAchievementUnlocked(Achievement achievement) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(achievement.icon, color: Colors.amber, size: 20),
            const SizedBox(width: 8),
            Text('¡Logro desbloqueado: ${achievement.title}!'),
          ],
        ),
        backgroundColor: AppColors.primary,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _showAddNoteDialog() {
    final titleController = TextEditingController();
    final contentController = TextEditingController();
    Color selectedColor = const Color(0xFFFFF9C4);

    final colors = [
      const Color(0xFFFFF9C4),
      const Color(0xFFB2EBF2),
      const Color(0xFFC8E6C9),
      const Color(0xFFFFCDD2),
      const Color(0xFFE1BEE7),
    ];

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text(
            'Nueva Nota',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Título',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: contentController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Contenido',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Text(
                    'Color:',
                    style: TextStyle(fontSize: 13),
                  ),
                  const SizedBox(width: 8),
                  ...colors.map((color) => GestureDetector(
                        onTap: () =>
                            setDialogState(() => selectedColor = color),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: selectedColor == color
                                ? Border.all(
                                    color: AppColors.primary, width: 2.5)
                                : null,
                          ),
                        ),
                      )),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.trim().isNotEmpty) {
                  setState(() {
                    _notes.add(Note(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      title: titleController.text.trim(),
                      content: contentController.text.trim(),
                      createdAt: DateTime.now(),
                      color: selectedColor,
                    ));
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final unlockedAchievements =
        _achievements.where((a) => a.isUnlocked).toList();
    final nextAchievement =
        _achievements.firstWhere((a) => !a.isUnlocked, orElse: () => _achievements.last);

    return Scaffold(
      appBar: AppBar(
        title: const Text('InstiTrack'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_task_rounded),
            tooltip: 'Completar tarea',
            onPressed: _addTask,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logros desbloqueados
            _buildSectionCard(
              context,
              icon: Icons.emoji_events_rounded,
              title: 'Logros Desbloqueados',
              color: Colors.amber,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (unlockedAchievements.isEmpty) ...[
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.amber.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.info_outline_rounded,
                            color: Colors.amber,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Completa tareas para desbloquear logros. '
                              '¡Tu primer logro está a solo ${nextAchievement.requiredTasks - _completedTasks} '
                              'tareas de distancia!',
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Próximos logros',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                  ] else ...[
                    ...unlockedAchievements.map((a) => _buildAchievementTile(a, true)),
                    const SizedBox(height: 12),
                    const Text(
                      'Próximos logros',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  ..._achievements
                      .where((a) => !a.isUnlocked)
                      .take(3)
                      .map((a) => _buildAchievementTile(a, false)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Panel de notas
            _buildSectionCard(
              context,
              icon: Icons.sticky_note_2_rounded,
              title: 'Panel de Notas',
              color: AppColors.primary,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${_notes.length}',
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              child: Column(
                children: [
                  if (_notes.isEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: const Center(
                        child: Text(
                          'No hay notas todavía.\n¡Añade tu primera nota!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    )
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 1.3,
                      ),
                      itemCount: _notes.length,
                      itemBuilder: (context, index) =>
                          _buildNoteCard(_notes[index], index),
                    ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _showAddNoteDialog,
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text('+ Añadir Nota'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Tu progreso
            _buildSectionCard(
              context,
              icon: Icons.trending_up_rounded,
              title: 'Tu Progreso',
              color: AppColors.success,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _buildProgressStat(
                          'Puntos Totales',
                          _totalPoints.toString(),
                          Icons.stars_rounded,
                          Colors.amber,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildProgressStat(
                          'Tareas Completadas',
                          _completedTasks.toString(),
                          Icons.task_alt_rounded,
                          AppColors.success,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  if (_completedTasks > 0) ...[
                    LinearProgressIndicator(
                      value: (_completedTasks % 5) / 5,
                      backgroundColor: AppColors.divider,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.primary,
                      ),
                      borderRadius: BorderRadius.circular(4),
                      minHeight: 8,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Próximo logro: ${5 - (_completedTasks % 5)} tareas más',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Botones interactivos
            _buildSectionCard(
              context,
              icon: Icons.widgets_rounded,
              title: 'Funciones Rápidas',
              color: AppColors.primaryLight,
              child: Row(
                children: [
                  _buildQuickActionButton(
                    '01',
                    'Completar\nTarea',
                    Icons.check_circle_outline_rounded,
                    AppColors.primary,
                    _addTask,
                  ),
                  const SizedBox(width: 10),
                  _buildQuickActionButton(
                    '02',
                    'Recordatorio',
                    Icons.notifications_active_rounded,
                    Colors.orange,
                    () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Recordatorio activado')),
                    ),
                  ),
                  const SizedBox(width: 10),
                  _buildQuickActionButton(
                    '03',
                    'Recompensa',
                    Icons.redeem_rounded,
                    Colors.purple,
                    () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Ver recompensas')),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color color,
    required Widget child,
    Widget? trailing,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (trailing != null) ...[
                  const Spacer(),
                  trailing,
                ],
              ],
            ),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementTile(Achievement achievement, bool unlocked) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: unlocked
                  ? Colors.amber.withOpacity(0.15)
                  : AppColors.divider.withOpacity(0.5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              achievement.icon,
              color: unlocked ? Colors.amber : AppColors.textSecondary,
              size: 18,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  achievement.title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: unlocked
                        ? AppColors.textPrimary
                        : AppColors.textSecondary,
                  ),
                ),
                if (!unlocked && achievement.requiredTasks > 0)
                  Text(
                    '${achievement.requiredTasks - _completedTasks.clamp(0, achievement.requiredTasks)} tareas restantes',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
          if (unlocked)
            const Icon(Icons.check_circle_rounded,
                color: Colors.amber, size: 18),
        ],
      ),
    );
  }

  Widget _buildNoteCard(Note note, int index) {
    return GestureDetector(
      onLongPress: () {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Eliminar nota'),
            content: const Text('¿Quieres eliminar esta nota?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancelar'),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() => _notes.removeAt(index));
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error),
                child: const Text('Eliminar'),
              ),
            ],
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: note.color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              note.title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
                color: Color(0xFF333333),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (note.content.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                note.content,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF555555),
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildProgressStat(
      String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionButton(
    String number,
    String label,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.08),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: color.withOpacity(0.2)),
          ),
          child: Column(
            children: [
              Text(
                number,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: color.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 6),
              Icon(icon, color: color, size: 26),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: color,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
