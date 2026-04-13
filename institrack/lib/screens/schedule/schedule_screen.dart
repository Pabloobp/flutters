import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class ScheduleEvent {
  final String subject;
  final String startTime;
  final String endTime;
  final Color color;
  final String room;
  final String teacher;

  const ScheduleEvent({
    required this.subject,
    required this.startTime,
    required this.endTime,
    required this.color,
    required this.room,
    required this.teacher,
  });
}

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  int _selectedDayIndex = DateTime.now().weekday - 1;

  final List<String> _days = ['LUN', 'MAR', 'MIÉ', 'JUE', 'VIE'];
  final List<String> _fullDays = [
    'Lunes',
    'Martes',
    'Miércoles',
    'Jueves',
    'Viernes',
  ];

  final Map<int, List<ScheduleEvent>> _schedule = {
    0: [
      // Lunes
      ScheduleEvent(
        subject: 'Matemáticas',
        startTime: '08:00',
        endTime: '09:00',
        color: Color(0xFF1B8A8A),
        room: 'Aula 12',
        teacher: 'Prof. García',
      ),
      ScheduleEvent(
        subject: 'Lengua y Literatura',
        startTime: '09:00',
        endTime: '10:00',
        color: Color(0xFF7B1FA2),
        room: 'Aula 8',
        teacher: 'Prof. Martínez',
      ),
      ScheduleEvent(
        subject: 'Recreo',
        startTime: '10:00',
        endTime: '10:30',
        color: Color(0xFFBDBDBD),
        room: 'Patio',
        teacher: '',
      ),
      ScheduleEvent(
        subject: 'Historia',
        startTime: '10:30',
        endTime: '11:30',
        color: Color(0xFFE64A19),
        room: 'Aula 5',
        teacher: 'Prof. López',
      ),
      ScheduleEvent(
        subject: 'Inglés',
        startTime: '11:30',
        endTime: '12:30',
        color: Color(0xFF1565C0),
        room: 'Aula 15',
        teacher: 'Prof. Smith',
      ),
      ScheduleEvent(
        subject: 'Física',
        startTime: '12:30',
        endTime: '13:30',
        color: Color(0xFF2E7D32),
        room: 'Lab. 2',
        teacher: 'Prof. Sánchez',
      ),
    ],
    1: [
      // Martes
      ScheduleEvent(
        subject: 'Inglés',
        startTime: '08:00',
        endTime: '09:00',
        color: Color(0xFF1565C0),
        room: 'Aula 15',
        teacher: 'Prof. Smith',
      ),
      ScheduleEvent(
        subject: 'Matemáticas',
        startTime: '09:00',
        endTime: '10:00',
        color: Color(0xFF1B8A8A),
        room: 'Aula 12',
        teacher: 'Prof. García',
      ),
      ScheduleEvent(
        subject: 'Recreo',
        startTime: '10:00',
        endTime: '10:30',
        color: Color(0xFFBDBDBD),
        room: 'Patio',
        teacher: '',
      ),
      ScheduleEvent(
        subject: 'Química',
        startTime: '10:30',
        endTime: '11:30',
        color: Color(0xFFAD1457),
        room: 'Lab. 1',
        teacher: 'Prof. Ruiz',
      ),
      ScheduleEvent(
        subject: 'Educación Física',
        startTime: '11:30',
        endTime: '12:30',
        color: Color(0xFF558B2F),
        room: 'Gimnasio',
        teacher: 'Prof. Torres',
      ),
    ],
    2: [
      // Miércoles
      ScheduleEvent(
        subject: 'Lengua y Literatura',
        startTime: '08:00',
        endTime: '09:00',
        color: Color(0xFF7B1FA2),
        room: 'Aula 8',
        teacher: 'Prof. Martínez',
      ),
      ScheduleEvent(
        subject: 'Historia',
        startTime: '09:00',
        endTime: '10:00',
        color: Color(0xFFE64A19),
        room: 'Aula 5',
        teacher: 'Prof. López',
      ),
      ScheduleEvent(
        subject: 'Recreo',
        startTime: '10:00',
        endTime: '10:30',
        color: Color(0xFFBDBDBD),
        room: 'Patio',
        teacher: '',
      ),
      ScheduleEvent(
        subject: 'Matemáticas',
        startTime: '10:30',
        endTime: '11:30',
        color: Color(0xFF1B8A8A),
        room: 'Aula 12',
        teacher: 'Prof. García',
      ),
      ScheduleEvent(
        subject: 'Tecnología',
        startTime: '11:30',
        endTime: '12:30',
        color: Color(0xFFEF6C00),
        room: 'Taller',
        teacher: 'Prof. Navarro',
      ),
      ScheduleEvent(
        subject: 'Inglés',
        startTime: '12:30',
        endTime: '13:30',
        color: Color(0xFF1565C0),
        room: 'Aula 15',
        teacher: 'Prof. Smith',
      ),
    ],
    3: [
      // Jueves
      ScheduleEvent(
        subject: 'Física',
        startTime: '08:00',
        endTime: '09:00',
        color: Color(0xFF2E7D32),
        room: 'Lab. 2',
        teacher: 'Prof. Sánchez',
      ),
      ScheduleEvent(
        subject: 'Química',
        startTime: '09:00',
        endTime: '10:00',
        color: Color(0xFFAD1457),
        room: 'Lab. 1',
        teacher: 'Prof. Ruiz',
      ),
      ScheduleEvent(
        subject: 'Recreo',
        startTime: '10:00',
        endTime: '10:30',
        color: Color(0xFFBDBDBD),
        room: 'Patio',
        teacher: '',
      ),
      ScheduleEvent(
        subject: 'Lengua y Literatura',
        startTime: '10:30',
        endTime: '11:30',
        color: Color(0xFF7B1FA2),
        room: 'Aula 8',
        teacher: 'Prof. Martínez',
      ),
      ScheduleEvent(
        subject: 'Tecnología',
        startTime: '11:30',
        endTime: '12:30',
        color: Color(0xFFEF6C00),
        room: 'Taller',
        teacher: 'Prof. Navarro',
      ),
    ],
    4: [
      // Viernes
      ScheduleEvent(
        subject: 'Historia',
        startTime: '08:00',
        endTime: '09:00',
        color: Color(0xFFE64A19),
        room: 'Aula 5',
        teacher: 'Prof. López',
      ),
      ScheduleEvent(
        subject: 'Educación Física',
        startTime: '09:00',
        endTime: '10:00',
        color: Color(0xFF558B2F),
        room: 'Gimnasio',
        teacher: 'Prof. Torres',
      ),
      ScheduleEvent(
        subject: 'Recreo',
        startTime: '10:00',
        endTime: '10:30',
        color: Color(0xFFBDBDBD),
        room: 'Patio',
        teacher: '',
      ),
      ScheduleEvent(
        subject: 'Matemáticas',
        startTime: '10:30',
        endTime: '11:30',
        color: Color(0xFF1B8A8A),
        room: 'Aula 12',
        teacher: 'Prof. García',
      ),
      ScheduleEvent(
        subject: 'Lengua y Literatura',
        startTime: '11:30',
        endTime: '12:30',
        color: Color(0xFF7B1FA2),
        room: 'Aula 8',
        teacher: 'Prof. Martínez',
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final todayEvents = _schedule[_selectedDayIndex] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Horario'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Configuración por asignatura',
            onPressed: _showSubjectSettings,
          ),
        ],
      ),
      body: Column(
        children: [
          // Selector de días
          Container(
            color: Theme.of(context).appBarTheme.backgroundColor,
            padding: const EdgeInsets.only(
              left: 12,
              right: 12,
              bottom: 16,
              top: 4,
            ),
            child: Row(
              children: List.generate(_days.length, (index) {
                final isSelected = index == _selectedDayIndex;
                return Expanded(
                  child: GestureDetector(
                    onTap: () =>
                        setState(() => _selectedDayIndex = index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white
                            : Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [
                          Text(
                            _days[index],
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: isSelected
                                  ? AppColors.primary
                                  : Colors.white,
                            ),
                          ),
                          if (index == DateTime.now().weekday - 1) ...[
                            const SizedBox(height: 2),
                            Container(
                              width: 5,
                              height: 5,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primary
                                    : Colors.white.withOpacity(0.8),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          // Lista de eventos
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: todayEvents.length,
              itemBuilder: (context, index) {
                final event = todayEvents[index];
                final isBreak = event.subject == 'Recreo';
                return _buildEventCard(event, isBreak);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Función de añadir clase próximamente')),
        ),
        icon: const Icon(Icons.add),
        label: const Text('Añadir clase'),
      ),
    );
  }

  Widget _buildEventCard(ScheduleEvent event, bool isBreak) {
    if (isBreak) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            SizedBox(
              width: 50,
              child: Text(
                event.startTime,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            Expanded(
              child: Container(
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.divider,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '☕ Recreo (${event.startTime} - ${event.endTime})',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.startTime,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  event.endTime,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Container(
            width: 4,
            height: 60,
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              color: event.color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: event.color.withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: event.color.withOpacity(0.2),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          event.subject,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: event.color,
                          ),
                        ),
                        if (event.teacher.isNotEmpty) ...[
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              Icon(Icons.person_outline,
                                  size: 12, color: AppColors.textSecondary),
                              const SizedBox(width: 4),
                              Text(
                                event.teacher,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                        const SizedBox(height: 3),
                        Row(
                          children: [
                            Icon(Icons.room_outlined,
                                size: 12, color: AppColors.textSecondary),
                            const SizedBox(width: 4),
                            Text(
                              event.room,
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: event.color.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '1h',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: event.color,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSubjectSettings() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        maxChildSize: 0.85,
        builder: (context, scrollController) => Column(
          children: [
            const SizedBox(height: 8),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.divider,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Configuración por Asignatura',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Divider(height: 20),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildSubjectSettingRow(
                      'Matemáticas', Color(0xFF1B8A8A), true),
                  _buildSubjectSettingRow(
                      'Lengua y Literatura', Color(0xFF7B1FA2), true),
                  _buildSubjectSettingRow(
                      'Historia', Color(0xFFE64A19), false),
                  _buildSubjectSettingRow(
                      'Inglés', Color(0xFF1565C0), true),
                  _buildSubjectSettingRow(
                      'Física', Color(0xFF2E7D32), true),
                  _buildSubjectSettingRow(
                      'Química', Color(0xFFAD1457), false),
                  _buildSubjectSettingRow(
                      'Tecnología', Color(0xFFEF6C00), true),
                  _buildSubjectSettingRow(
                      'Educación Física', Color(0xFF558B2F), false),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubjectSettingRow(String subject, Color color, bool notify) {
    return StatefulBuilder(
      builder: (context, setState) {
        bool currentValue = notify;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  subject,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ),
              Text(
                'Notif.',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: 8),
              Switch(
                value: currentValue,
                onChanged: (value) => setState(() {
                  currentValue = value;
                }),
              ),
            ],
          ),
        );
      },
    );
  }
}
