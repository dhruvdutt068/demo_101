import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/routine_card.dart';

class RoutineScreen extends StatefulWidget {
  const RoutineScreen({super.key});

  @override
  State<RoutineScreen> createState() => _RoutineScreenState();
}

class _RoutineScreenState extends State<RoutineScreen> {
  final List<Map<String, dynamic>> _morningRoutine = [
    {'title': 'Cleanser', 'subtitle': 'Wash face gently with lukewarm water', 'icon': Icons.water_drop, 'done': false},
    {'title': 'Toner', 'subtitle': 'Balance your skin pH', 'icon': Icons.opacity, 'done': false},
    {'title': 'Serum', 'subtitle': 'Apply vitamin C or niacinamide', 'icon': Icons.science, 'done': false},
    {'title': 'Moisturizer', 'subtitle': 'Lock in hydration', 'icon': Icons.spa, 'done': false},
    {'title': 'Sunscreen', 'subtitle': 'SPF 30+ every morning', 'icon': Icons.wb_sunny, 'done': false},
  ];

  final List<Map<String, dynamic>> _nightRoutine = [
    {'title': 'Makeup Remover', 'subtitle': 'Remove all traces of makeup', 'icon': Icons.cleaning_services, 'done': false},
    {'title': 'Cleanser', 'subtitle': 'Double cleanse thoroughly', 'icon': Icons.water_drop, 'done': false},
    {'title': 'Retinol', 'subtitle': 'Anti-aging treatment', 'icon': Icons.nights_stay, 'done': false},
    {'title': 'Night Cream', 'subtitle': 'Deep moisturize overnight', 'icon': Icons.bedtime, 'done': false},
    {'title': 'Eye Cream', 'subtitle': 'Reduce dark circles', 'icon': Icons.remove_red_eye, 'done': false},
  ];

  bool _showMorning = true;

  List<Map<String, dynamic>> get _activeRoutine =>
      _showMorning ? _morningRoutine : _nightRoutine;

  int get _completedCount =>
      _activeRoutine.where((r) => r['done'] as bool).length;

  void _resetAll() {
    setState(() {
      for (final item in _morningRoutine) item['done'] = false;
      for (final item in _nightRoutine) item['done'] = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final routine = _activeRoutine;

    return Scaffold(
      backgroundColor: AppColors.lightPink,
      appBar: AppBar(
        backgroundColor: AppColors.primaryPink,
        title: const Text(
          AppStrings.routineTitle,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _resetAll,
            tooltip: 'Reset all',
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: AppColors.primaryPink,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Row(
              children: [
                Expanded(child: _TabButton(label: 'Morning', icon: Icons.wb_sunny, selected: _showMorning, onTap: () => setState(() => _showMorning = true))),
                const SizedBox(width: 10),
                Expanded(child: _TabButton(label: 'Night', icon: Icons.nights_stay, selected: !_showMorning, onTap: () => setState(() => _showMorning = false))),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: routine.isEmpty ? 0 : _completedCount / routine.length,
                      backgroundColor: Colors.white,
                      valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primaryPink),
                      minHeight: 10,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '$_completedCount/${routine.length}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepPink,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 20),
              itemCount: routine.length,
              itemBuilder: (context, index) {
                return RoutineCard(
                  title: routine[index]['title'] as String,
                  subtitle: routine[index]['subtitle'] as String,
                  icon: routine[index]['icon'] as IconData,
                  isCompleted: routine[index]['done'] as bool,
                  onTap: () {
                    setState(() {
                      routine[index]['done'] = !(routine[index]['done'] as bool);
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _TabButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.white.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: selected ? AppColors.primaryPink : Colors.white, size: 18),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: selected ? AppColors.primaryPink : Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
