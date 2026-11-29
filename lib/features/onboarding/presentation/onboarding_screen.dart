import 'package:flutter/material.dart';
import 'package:kairo/core/theme/kairo_spacing.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({required this.onFinish, super.key});

  final VoidCallback onFinish;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  static const _pages = [
    _OnboardingPage(
      icon: Icons.waving_hand_rounded,
      title: 'Bienvenido a Kairo',
      body:
          'Kairo te ayuda a organizar tus actividades, medir cuánto tiempo '
          'les dedicas y ver si cumples lo que te propones. En unas '
          'pantallas te explicamos cómo funciona.',
    ),
    _OnboardingPage(
      icon: Icons.home_rounded,
      title: 'Inicio',
      body:
          'Es tu agenda: lo que vence hoy y en los próximos días, junto con '
          'tus eventos. Desde aquí también puedes pegar o compartir un '
          'texto (un mensaje del profesor, por ejemplo) y Kairo lo '
          'convierte en actividad.',
    ),
    _OnboardingPage(
      icon: Icons.library_add_rounded,
      title: 'Actividades',
      body:
          'Cada actividad tiene título, categoría, fecha de entrega y '
          'prioridad. Su estado puede ser Pendiente, En progreso o '
          'Completada: cámbialo al editarla o toca el círculo para '
          'completarla. La materia es opcional y puedes crearla al vuelo.',
    ),
    _OnboardingPage(
      icon: Icons.watch_later_rounded,
      title: 'Tiempo',
      body:
          'Inicia el cronómetro cuando empieces a trabajar y deténlo al '
          'terminar, o agrega un registro manual. Cada registro pertenece '
          'a una categoría y, si quieres, a una actividad pendiente o en '
          'progreso.',
    ),
    _OnboardingPage(
      icon: Icons.star_rounded,
      title: 'Metas',
      body:
          'Una meta es un mínimo por categoría y periodo, por ejemplo '
          '5 horas de Estudio a la semana. Kairo lo calcula con el tiempo '
          'que registras. Al terminar cada periodo, el Historial guarda si '
          'la cumpliste.',
    ),
    _OnboardingPage(
      icon: Icons.menu_rounded,
      title: 'Más',
      body:
          'Aquí están tus materias, recordatorios por Telegram, reportes de '
          'carga y descanso, la autoevaluación semanal y el enlace con el '
          'bot de Kairo. Puedes volver a ver esta guía cuando quieras en '
          'Más > Cómo funciona Kairo.',
    ),
  ];

  bool get _last => _page == _pages.length - 1;

  void _next() {
    if (_last) {
      widget.onFinish();
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: widget.onFinish,
                child: Text(_last ? 'Cerrar' : 'Omitir'),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (value) => setState(() => _page = value),
                children: _pages,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < _pages.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: i == _page ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _page
                          ? scheme.primary
                          : scheme.outlineVariant,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(KairoSpacing.page),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _next,
                  child: Text(_last ? 'Empezar' : 'Siguiente'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: KairoSpacing.page,
        vertical: KairoSpacing.lg,
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 52,
            backgroundColor: scheme.secondary.withValues(alpha: 0.12),
            child: Icon(icon, size: 48, color: scheme.secondary),
          ),
          const SizedBox(height: KairoSpacing.xl),
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: scheme.primary,
            ),
          ),
          const SizedBox(height: KairoSpacing.lg),
          Text(
            body,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
