import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Signalé à chaque frappe : le clavier Android ne produit pas d'événement
/// tactile, sans quoi l'application se verrouillerait pendant la saisie.
final userActivity = ValueNotifier<int>(0);

/// Chargement et erreur communs à tous les écrans.
class AsyncView<T> extends StatelessWidget {
  const AsyncView({super.key, required this.value, required this.builder});

  final AsyncValue<T> value;
  final Widget Function(T data) builder;

  @override
  Widget build(BuildContext context) {
    return value.when(
      data: builder,
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(child: Text('Erreur : $error')),
    );
  }
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(message)));
}

/// Exécute une écriture et signale l'échec au lieu de l'ignorer.
Future<bool> runSafely(
    BuildContext context, Future<void> Function() action) async {
  try {
    await action();
    return true;
  } catch (error) {
    final reason = error is StateError ? error.message : '$error';
    if (context.mounted) showMessage(context, 'Opération refusée : $reason');
    return false;
  }
}

Future<bool> confirmAction(BuildContext context, String question) async {
  final answer = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(question),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Non'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Oui'),
        ),
      ],
    ),
  );
  return answer ?? false;
}

/// Motif obligatoire d'une action critique ; `null` si elle est abandonnée.
Future<String?> askReason(BuildContext context, String title) async {
  final values = await showFormDialog(
    context,
    title: title,
    confirm: 'Valider',
    fields: const [Field('reason', 'Motif')],
  );
  return values?['reason'];
}

class Field {
  const Field(
    this.key,
    this.label, {
    this.initial = '',
    this.required = true,
    this.number = false,
    this.secret = false,
    this.options,
    this.icons,
  });

  final String key;
  final String label;
  final String initial;
  final bool required;
  final bool number;
  final bool secret;

  /// Liste déroulante : valeur -> libellé.
  final Map<String, String>? options;

  /// Image affichée devant une option : valeur -> image.
  final Map<String, Widget>? icons;
}

Future<Map<String, String>?> showFormDialog(
  BuildContext context, {
  required String title,
  required List<Field> fields,
  String confirm = 'Enregistrer',
}) {
  return showDialog<Map<String, String>>(
    context: context,
    builder: (_) =>
        _FormDialog(title: title, fields: fields, confirm: confirm),
  );
}

class _FormDialog extends StatefulWidget {
  const _FormDialog(
      {required this.title, required this.fields, required this.confirm});

  final String title;
  final List<Field> fields;
  final String confirm;

  @override
  State<_FormDialog> createState() => _FormDialogState();
}

class _FormDialogState extends State<_FormDialog> {
  final _form = GlobalKey<FormState>();
  late final _controllers = {
    for (final f in widget.fields)
      f.key: TextEditingController(
        text: f.initial.isEmpty && f.options != null && f.options!.isNotEmpty
            ? f.options!.keys.first
            : f.initial,
      ),
  };

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    Navigator.of(context).pop({
      for (final e in _controllers.entries) e.key: e.value.text.trim(),
    });
  }

  Widget _input(Field field) {
    final controller = _controllers[field.key]!;
    final decoration = InputDecoration(
      labelText: field.label,
      border: const OutlineInputBorder(),
    );
    final options = field.options;
    if (options != null) {
      return InputDecorator(
        decoration: decoration,
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: controller.text,
            isExpanded: true,
            isDense: true,
            items: [
              for (final e in options.entries)
                DropdownMenuItem(
                  value: e.key,
                  child: Row(
                    children: [
                      if (field.icons?[e.key] case final icon?) ...[
                        icon,
                        const SizedBox(width: 10),
                      ],
                      Flexible(
                        child:
                            Text(e.value, overflow: TextOverflow.ellipsis),
                      ),
                    ],
                  ),
                ),
            ],
            onChanged: (value) => setState(() => controller.text = value!),
          ),
        ),
      );
    }
    return TextFormField(
      controller: controller,
      decoration: decoration,
      obscureText: field.secret,
      keyboardType: field.number ? TextInputType.number : null,
      inputFormatters:
          field.number ? [FilteringTextInputFormatter.digitsOnly] : null,
      validator: (value) =>
          field.required && (value ?? '').trim().isEmpty ? 'Obligatoire' : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      title: Text(widget.title),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _form,
          onChanged: () => userActivity.value++,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final field in widget.fields)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: _input(field),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Annuler'),
        ),
        FilledButton(onPressed: _submit, child: Text(widget.confirm)),
      ],
    );
  }
}
