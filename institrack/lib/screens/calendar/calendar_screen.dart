import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class CalendarEvent {
  final int day;
  final String title;
  final String subject;
  final Color color;
  final String type;

  const CalendarEvent({
    required this.day,
    required this.title,
    required this.subject,
    required this.color,
    required this.type,
  });
}

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  int _currentMonth = 2;
  int _currentYear = 2025;
  int? _selectedDay;

  final List<CalendarEvent> _events = [
    CalendarEvent(
      day: 10,
      title: 'Examen de Mates',
      subject: 'Matemáticas',
      color: Color(0xFF1B8A8A),
      type: 'Examen',
    ),
    CalendarEvent(
      day: 12,
      title: 'Entrega de Lengua',
      subject: 'Lengua y Literatura',
      color: Color(0xFF7B1FA2),
      type: 'Entrega',
    ),
    CalendarEvent(
      day: 14,
      title: 'Trabajo de Inglés',
      subject: 'Inglés',
      color: Color(0xFF1565C0),
      type: 'Trabajo',
    ),
    CalendarEvent(
      day: 20,
      title: 'Examen de Historia',
      subject: 'Historia',
      color: Color(0xFFE64A19),
      type: 'Examen',
    ),
    CalendarEvent(
      day: 25,
      title: 'Práctica de Física',
      subject: 'Física',
      color: Color(0xFF2E7D32),
      type: 'Práctica',
    ),
  ];

  final List<String> _monthNames = [
    'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
    'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre',
  ];

  final List<String> _weekDays = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

  int _getDaysInMonth(int month, int year) {
    return DateTime(year, month + 1, 0).day;
  }

  int _getFirstWeekDay(int month, int year) {
    final firstDay = DateTime(year, month, 1);
    return (firstDay.weekday - 1) % 7;
  }

  List<CalendarEvent> _getEventsForDay(int day) {
    return _events.where((e) => e.day == day).toList();
  }

  bool _hasEvent(int day) {
    return _events.any((e) => e.day == day);
  }

  void _prevMonth() {
    setState(() {
      if (_currentMonth == 1) {
        _currentMonth = 12;
        _currentYear--;
      } else {
        _currentMonth--;
      }
      _selectedDay = null;
    });
  }

  void _nextMonth() {
    setState(() {
      if (_currentMonth == 12) {
        _currentMonth = 1;
        _currentYear++;
      } else {
        _currentMonth++;
      }
      _selectedDay = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final daysInMonth = _getDaysInMonth(_currentMonth, _currentYear);
    final firstWeekDay = _getFirstWeekDay(_currentMonth, _currentYear);
    final today = DateTime.now();
    final isCurrentMonth = today.month == _currentMonth &&
        today.year == _currentYear;

    final selectedDayEvents =
        _selectedDay != null ? _getEventsForDay(_selectedDay!) : <CalendarEvent>[];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendario'),
        actions: [
          IconButton(
            icon: const Icon(Icons.today_rounded),
            tooltip: 'Ir a hoy',
            onPressed: () => setState(() {
              _currentMonth = today.month;
              _currentYear = today.year;
              _selectedDay = today.day;
            }),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Calendario
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Encabezado mes/año
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: _prevMonth,
                            icon: const Icon(Icons.chevron_left_rounded),
                            color: AppColors.primary,
                          ),
                          Text(
                            '${_monthNames[_currentMonth - 1]} $_currentYear',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                          IconButton(
                            onPressed: _nextMonth,
                            icon: const Icon(Icons.chevron_right_rounded),
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Días de la semana
                      Row(
                        children: _weekDays.map((day) {
                          return Expanded(
                            child: Center(
                              child: Text(
                                day,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 8),
                      // Grid del calendario
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          childAspectRatio: 1,
                        ),
                        itemCount: firstWeekDay + daysInMonth,
                        itemBuilder: (context, index) {
                          if (index < firstWeekDay) {
                            return const SizedBox();
                          }
                          final day = index - firstWeekDay + 1;
                          final isToday = isCurrentMonth && day == today.day;
                          final isSelected = day == _selectedDay;
                          final hasEvent = _hasEvent(day);
                          final dayEvents = _getEventsForDay(day);

                          return GestureDetector(
                            onTap: () => setState(() {
                              _selectedDay = day == _selectedDay ? null : day;
                            }),
                            child: Container(
                              margin: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primary
                                    : isToday
                                        ? AppColors.primary.withOpacity(0.1)
                                        : null,
                                shape: BoxShape.circle,
                                border: isToday && !isSelected
                                    ? Border.all(
                                        color: AppColors.primary, width: 1.5)
                                    : null,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    '$day',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: isToday || isSelected
                                          ? FontWeight.w700
                                          : FontWeight.normal,
                                      color: isSelected
                                          ? Colors.white
                                          : isToday
                                              ? AppColors.primary
                                              : AppColors.textPrimary,
                                    ),
                                  ),
                                  if (hasEvent)
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: dayEvents.take(3).map((e) {
                                        return Container(
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 1),
                                          width: 4,
                                          height: 4,
                                          decoration: BoxDecoration(
                                            color: isSelected
                                                ? Colors.white
                                                : e.color,
                                            shape: BoxShape.circle,
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Eventos del día seleccionado
              if (_selectedDay != null) ...[
                Text(
                  selectedDayEvents.isEmpty
                      ? 'Sin eventos el $_selectedDay de ${_monthNames[_currentMonth - 1]}'
                      : 'Eventos del $_selectedDay de ${_monthNames[_currentMonth - 1]}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 10),
                ...selectedDayEvents.map((e) => _buildEventDetail(e)),
                if (selectedDayEvents.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: Row(
                       children: [
                        const Icon(
                          Icons.event_available_rounded,
                          color: AppColors.textSecondary,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'No hay eventos para este día',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
              ] else ...[
                // Próximos eventos
                const Text(
                  'Próximos Eventos',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 10),
                ..._events.map((e) => _buildEventDetail(e)),
              ],
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddEventDialog,
        icon: const Icon(Icons.event_rounded),
        label: const Text('Añadir evento'),
      ),
    );
  }

  Widget _buildEventDetail(CalendarEvent event) {
    final Map<String, IconData> typeIcons = {
      'Examen': Icons.quiz_rounded,
      'Entrega': Icons.assignment_rounded,
      'Trabajo': Icons.work_rounded,
      'Práctica': Icons.science_rounded,
    };

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: event.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: event.color.withOpacity(0.3),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${event.day}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: event.color,
                    ),
                  ),
                  Text(
                    _monthNames[_currentMonth - 1].substring(0, 3),
                    style: TextStyle(
                      fontSize: 9,
                      color: event.color,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    event.subject,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: event.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    typeIcons[event.type] ?? Icons.event_rounded,
                    size: 12,
                    color: event.color,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    event.type,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: event.color,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddEventDialog() {
    final titleController = TextEditingController();
    int selectedDay = _selectedDay ?? 1;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Nuevo Evento',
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
                labelText: 'Título del evento',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            StatefulBuilder(
              builder: (context, setState) => Row(
                children: [
                  const Text('Día: '),
                  const Spacer(),
                  IconButton(
                    onPressed: () => setState(
                      () => selectedDay = (selectedDay - 1).clamp(
                        1,
                        _getDaysInMonth(_currentMonth, _currentYear),
                      ),
                    ),
                    icon: const Icon(Icons.remove_circle_outline),
                    color: AppColors.primary,
                  ),
                  Text(
                    '$selectedDay',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  IconButton(
                    onPressed: () => setState(
                      () => selectedDay = (selectedDay + 1).clamp(
                        1,
                        _getDaysInMonth(_currentMonth, _currentYear),
                      ),
                    ),
                    icon: const Icon(Icons.add_circle_outline),
                    color: AppColors.primary,
                  ),
                ],
              ),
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
                  _events.add(CalendarEvent(
                    day: selectedDay,
                    title: titleController.text.trim(),
                    subject: 'Personal',
                    color: AppColors.primary,
                    type: 'Evento',
                  ));
                  _selectedDay = selectedDay;
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }
}
