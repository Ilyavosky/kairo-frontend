import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kairo/core/api/dio_exception_mapper.dart';
import 'package:kairo/core/theme/kairo_spacing.dart';
import 'package:kairo/features/subjects/data/models/subject.dart';
import 'package:kairo/features/subjects/data/models/subject_input.dart';
import 'package:kairo/features/subjects/data/subjects_api.dart';
import 'package:kairo/features/subjects/domain/subject_validator.dart';

Future<Subject?> showQuickSubjectDialog(BuildContext context) {
  return showDialog<Subject>(
    context: context,
    builder: (context) => const _QuickSubjectDialog(),
  );
}

class _QuickSubjectDialog extends ConsumerStatefulWidget {
  const _QuickSubjectDialog();

  @override
  ConsumerState<_QuickSubjectDialog> createState() =>
      _QuickSubjectDialogState();
}

class _QuickSubjectDialogState extends ConsumerState<_QuickSubjectDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _periodController = TextEditingController();
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _nameController.dispose();
    _periodController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final subject = await ref
          .read(subjectsApiProvider)
          .create(
            SubjectInput(
              name: _nameController.text.trim(),
              period: _periodController.text.trim(),
            ),
          );
      ref.invalidate(subjectsProvider);
      if (mounted) {
        Navigator.of(context).pop(subject);
      }
    } on Object catch (error) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = toAppException(error).message;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      title: const Text('Nueva materia'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Las materias agrupan tus actividades. Puedes completar '
                'docente y clave después, en Más > Materias.',
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: KairoSpacing.lg),
              TextFormField(
                controller: _nameController,
                enabled: !_saving,
                textInputAction: TextInputAction.next,
                validator: SubjectValidator.name,
                decoration: const InputDecoration(
                  labelText: 'Nombre',
                  hintText: 'Ej. Base de Datos en la Nube',
                ),
              ),
              const SizedBox(height: KairoSpacing.lg),
              TextFormField(
                controller: _periodController,
                enabled: !_saving,
                validator: SubjectValidator.period,
                decoration: const InputDecoration(
                  labelText: 'Periodo',
                  hintText: 'Ej. Ago-Dic 2026',
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: KairoSpacing.md),
                Text(
                  _error!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: const Text('Crear'),
        ),
      ],
    );
  }
}
