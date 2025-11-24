import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_code_editor/flutter_code_editor.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/utils/helpers.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/report.dart';
import '../../domain/repositories/report_repository.dart';
import '../providers/reports_provider.dart';
import '../widgets/report_form_field.dart';

class CreateReportPage extends ConsumerStatefulWidget {
  final String? programId;

  const CreateReportPage({
    super.key,
    this.programId,
  });

  @override
  ConsumerState<CreateReportPage> createState() => _CreateReportPageState();
}

class _CreateReportPageState extends ConsumerState<CreateReportPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _programController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _stepsController = TextEditingController();
  final _impactController = TextEditingController();
  final _codeController = CodeController();

  String _selectedSeverity = 'Medium';
  final List<String> _severities = ['Critical', 'High', 'Medium', 'Low', 'Info'];

  @override
  void initState() {
    super.initState();
    if (widget.programId != null) {
      _programController.text = widget.programId!;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _programController.dispose();
    _descriptionController.dispose();
    _stepsController.dispose();
    _impactController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _submitReport() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final createState = ref.read(createReportProvider.notifier);

    final report = Report(
      id: const Uuid().v4(),
      title: _titleController.text,
      programId: _programController.text,
      programName: _programController.text, // TODO: Get actual program name
      severity: _selectedSeverity,
      status: 'New',
      description: _descriptionController.text,
      stepsToReproduce: _stepsController.text,
      proofOfConcept: _codeController.text.isNotEmpty ? _codeController.text : null,
      impact: _impactController.text,
      createdAt: DateTime.now(),
    );

    await createState.createReport(report);

    final state = ref.read(createReportProvider);

    if (mounted) {
      if (state.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${state.error}'),
            backgroundColor: Colors.red,
          ),
        );
      } else if (state.createdReport != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Report submitted successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        context.pop();
        ref.invalidate(reportsProvider);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final createState = ref.watch(createReportProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Report'),
        actions: [
          if (createState.isSubmitting)
            const Padding(
              padding: EdgeInsets.all(16),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            )
          else
            TextButton(
              onPressed: _submitReport,
              child: const Text('Submit'),
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ReportFormField(
                label: 'Title',
                hint: 'Brief description of the vulnerability',
                controller: _titleController,
                required: true,
                validator: (value) => Validators.required(value, fieldName: 'Title'),
              ),
              const SizedBox(height: 16),
              ReportFormField(
                label: 'Program',
                hint: 'Select or enter program name',
                controller: _programController,
                required: true,
                validator: (value) => Validators.required(value, fieldName: 'Program'),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedSeverity,
                decoration: const InputDecoration(
                  labelText: 'Severity *',
                  border: OutlineInputBorder(),
                ),
                items: _severities.map((severity) {
                  return DropdownMenuItem(
                    value: severity,
                    child: Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: AppTheme.getSeverityColor(severity),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(severity),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedSeverity = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),
              ReportFormField(
                label: 'Description',
                hint: 'Detailed description of the vulnerability',
                controller: _descriptionController,
                maxLines: 5,
                required: true,
                validator: (value) => Validators.required(value, fieldName: 'Description'),
              ),
              const SizedBox(height: 16),
              ReportFormField(
                label: 'Steps to Reproduce',
                hint: '1. Step one\n2. Step two\n3. Step three',
                controller: _stepsController,
                maxLines: 8,
                required: true,
                validator: (value) => Validators.required(value, fieldName: 'Steps to Reproduce'),
              ),
              const SizedBox(height: 16),
              Text(
                'Proof of Concept (Code)',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: CodeField(
                  controller: _codeController,
                ),
              ),
              const SizedBox(height: 16),
              ReportFormField(
                label: 'Impact',
                hint: 'Describe the potential impact of this vulnerability',
                controller: _impactController,
                maxLines: 4,
                required: true,
                validator: (value) => Validators.required(value, fieldName: 'Impact'),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: createState.isSubmitting ? null : _submitReport,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: createState.isSubmitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Submit Report'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
