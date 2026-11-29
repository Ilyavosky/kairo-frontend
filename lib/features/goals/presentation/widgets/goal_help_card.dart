import 'package:flutter/material.dart';
import 'package:kairo/core/theme/kairo_spacing.dart';

class GoalHelpCard extends StatelessWidget {
  const GoalHelpCard({this.initiallyExpanded = false, super.key});

  final bool initiallyExpanded;

  static const List<(IconData, String)> _lines = [
    (
      Icons.flag_outlined,
      'Eliges una categoría (por ejemplo Estudio) y un mínimo a alcanzar.',
    ),
    (
      Icons.timer_outlined,
      'Tiempo: suma los minutos que registras con el cronómetro o a mano '
          'en esa categoría.',
    ),
    (
      Icons.repeat,
      'Registros: cuenta cuántas sesiones de tiempo registras en esa '
          'categoría.',
    ),
    (
      Icons.autorenew,
      'El progreso empieza en cero cada día, cada lunes o el día 1 del mes. '
          'Al terminar el periodo, Historial guarda si la cumpliste.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Card(
      color: scheme.secondary.withValues(alpha: 0.08),
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: theme.copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: initiallyExpanded,
          leading: Icon(Icons.help_outline, color: scheme.primary),
          title: Text(
            '¿Cómo funcionan las metas?',
            style: theme.textTheme.titleSmall?.copyWith(color: scheme.primary),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(
            KairoSpacing.lg,
            0,
            KairoSpacing.lg,
            KairoSpacing.lg,
          ),
          children: [
            for (final (icon, text) in _lines)
              Padding(
                padding: const EdgeInsets.only(top: KairoSpacing.xs),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(icon, size: 18, color: scheme.secondary),
                    const SizedBox(width: KairoSpacing.sm),
                    Expanded(
                      child: Text(text, style: theme.textTheme.bodySmall),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
