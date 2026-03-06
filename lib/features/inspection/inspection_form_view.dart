import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:go_router/go_router.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class InspectionFormView extends StatefulWidget {
  const InspectionFormView({super.key, required this.category});

  final String category;

  @override
  State<InspectionFormView> createState() => _InspectionFormViewState();
}

class _InspectionFormViewState extends State<InspectionFormView> {
  final _textControllers = <String, TextEditingController>{};
  final _values = <String, dynamic>{};
  bool _loadingAi = false;

  @override
  void dispose() {
    for (final controller in _textControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<Map<String, dynamic>> _loadForm() async {
    final raw = await rootBundle.loadString('assets/data/inspection_form.json');
    return json.decode(raw) as Map<String, dynamic>;
  }

  Future<void> _runAiAssist() async {
    setState(() => _loadingAi = true);

    final picker = ImagePicker();
    await picker.pickImage(source: ImageSource.camera);

    _values['helmet'] = false;
    _values['guardrails'] = 'Missing';
    _textControllers.putIfAbsent('notes', () => TextEditingController()).text =
        'AI analysis: hard hat is missing and guardrails are incomplete.';

    setState(() => _loadingAi = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.category} Inspection')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.inspectionForm,
        child: FutureBuilder<Map<String, dynamic>>(
          future: _loadForm(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final form = snapshot.data!;
            final sections = (form['sections'] as List).cast<Map<String, dynamic>>();

            return ListView(
              physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
              padding: const EdgeInsets.all(AppSpacing.md),
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: context.surfaceVariant,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: context.outline),
                  ),
                  child: Row(
                    children: [
                      Hero(
                        tag: 'inspection-${widget.category}',
                        child: CircleAvatar(
                          backgroundColor: AppColors.primary.withValues(alpha: 0.2),
                          child: const Icon(Icons.search, color: AppColors.primary),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          form['title'] as String? ?? 'Inspection Form',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: _loadingAi ? null : _runAiAssist,
                        icon: const Icon(Icons.auto_awesome),
                        label: Text(_loadingAi ? 'Analyzing...' : 'Analyze with AI'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                for (final section in sections) ...[
                  Text(
                    section['title'] as String? ?? '',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ..._buildFields((section['fields'] as List).cast<Map<String, dynamic>>()),
                  const SizedBox(height: AppSpacing.lg),
                ],
                ElevatedButton(
                  onPressed: () => context.push('/inspection/preview'),
                  child: const Text('Preview'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  List<Widget> _buildFields(List<Map<String, dynamic>> fields) {
    final widgets = <Widget>[];
    for (final field in fields) {
      final type = field['type'] as String? ?? 'text';
      final id = field['id'] as String? ?? '';
      final label = field['label'] as String? ?? '';

      switch (type) {
        case 'checkbox':
          widgets.add(
            CheckboxListTile(
              value: (_values[id] as bool?) ?? false,
              onChanged: (value) => setState(() => _values[id] = value ?? false),
              title: Text(label),
            ),
          );
          break;
        case 'radio':
          final options = (field['options'] as List).cast<String>();
          widgets.add(Text(label));
          widgets.add(
            RadioGroup<String>(
              groupValue: _values[id] as String?,
              onChanged: (value) => setState(() => _values[id] = value),
              child: Column(
                children: options
                    .map(
                      (option) => RadioListTile<String>(
                        value: option,
                        title: Text(option),
                      ),
                    )
                    .toList(),
              ),
            ),
          );
          break;
        case 'text':
        default:
          final controller = _textControllers.putIfAbsent(id, () => TextEditingController());
          widgets.add(
            TextField(
              controller: controller,
              maxLines: (field['multiline'] == true) ? 4 : 1,
              decoration: InputDecoration(labelText: label),
              onChanged: (value) => _values[id] = value,
            ),
          );
          widgets.add(const SizedBox(height: AppSpacing.sm));
          break;
      }
    }
    return widgets;
  }
}

