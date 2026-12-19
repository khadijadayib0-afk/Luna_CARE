import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../data/firestore_repository.dart';

class ModulePages extends StatefulWidget {
  final int index;
  const ModulePages({super.key, required this.index});

  @override
  State<ModulePages> createState() => _ModulePagesState();
}

class _ModulePagesState extends State<ModulePages> {
  String query = '';

  static const moduleFields = <int, List<String>>{
    1: ['name', 'patientId', 'age', 'department', 'status'],
    2: ['name', 'specialty', 'phone', 'status'],
    3: ['name', 'role', 'phone', 'status'],
    4: ['patient', 'doctor', 'time', 'type', 'status'],
    5: ['name', 'head', 'doctors', 'beds'],
    6: ['patient', 'diagnosis', 'date', 'doctor', 'status'],
    7: ['test', 'patient', 'priority', 'status', 'date'],
    8: ['medication', 'strength', 'stock', 'status'],
    9: ['invoice', 'patient', 'amount', 'status', 'date'],
    10: ['ward', 'capacity', 'occupied', 'status'],
    11: ['title', 'category', 'time', 'status'],
  };

  static const moduleNames = <int, String>{
    1: 'Patients',
    2: 'Doctors',
    3: 'Staff',
    4: 'Appointments',
    5: 'Departments',
    6: 'Medical Records',
    7: 'Laboratory',
    8: 'Pharmacy',
    9: 'Billing & Payments',
    10: 'Bed Management',
    11: 'Notifications',
  };

  static const moduleCollections = <int, String>{
    1: 'patients',
    2: 'doctors',
    3: 'staff',
    4: 'appointments',
    5: 'departments',
    6: 'medicalRecords',
    7: 'laboratory',
    8: 'pharmacy',
    9: 'billing',
    10: 'beds',
    11: 'notifications',
  };

  static const moduleDescriptions = <int, String>{
    1: 'Manage patient records and admissions',
    2: 'Specialists and medical team availability',
    3: 'Hospital operations team',
    4: 'Schedule and monitor hospital appointments',
    5: 'Clinical departments and operating capacity',
    6: 'Secure clinical history and treatment records',
    7: 'Track tests, samples, and diagnostic reports',
    8: 'Medication inventory and dispensing',
    9: 'Invoices, balances, and payment records',
    10: 'Live ward occupancy and room availability',
    11: 'Recent alerts and operational updates',
  };

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return SingleChildScrollView(
      padding: EdgeInsets.all(width < 700 ? 16 : 28),
      child: widget.index >= 1 && widget.index <= 11
          ? _firestoreModule(
              moduleCollections[widget.index]!,
              moduleNames[widget.index]!,
              moduleDescriptions[widget.index]!,
              moduleFields[widget.index]!,
            )
          : widget.index == 12
          ? _analytics()
          : widget.index == 13
          ? _profile()
          : widget.index == 14
          ? _settings()
          : const SizedBox(),
    );
  }

  Widget _firestoreModule(
    String collection,
    String title,
    String subtitle,
    List<String> fields,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.navy,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(color: AppTheme.muted)),
                ],
              ),
            ),
            if (MediaQuery.sizeOf(context).width > 600)
              FilledButton.icon(
                onPressed: () => _firestoreDialog(collection, title, fields),
                icon: const Icon(Icons.add, size: 18),
                label: Text(
                  title == 'Appointments'
                      ? 'New appointment'
                      : title == 'Billing & Payments'
                      ? 'Create invoice'
                      : 'Add $title',
                ),
                style: FilledButton.styleFrom(backgroundColor: AppTheme.blue),
              ),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: 340,
          child: TextField(
            onChanged: (value) => setState(() => query = value),
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search, size: 20),
              hintText: 'Search $title...',
            ),
          ),
        ),
        const SizedBox(height: 14),
        StreamBuilder(
          stream: FirestoreRepository.instance.stream(collection),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return _message(
                'Unable to load $title',
                snapshot.error.toString(),
                isError: true,
              );
            }
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const SizedBox(
                height: 220,
                child: Center(child: CircularProgressIndicator()),
              );
            }
            final docs = snapshot.data?.docs ?? [];
            final filtered = docs.where((document) {
              final data = document.data();
              return fields.any(
                (field) => (data[field]?.toString() ?? '')
                    .toLowerCase()
                    .contains(query.toLowerCase()),
              );
            }).toList();
            if (filtered.isEmpty) {
              return _message(
                query.isEmpty ? 'No $title records yet' : 'No matches found',
                query.isEmpty
                    ? 'Use the Add button to create the first record.'
                    : 'Try a different search term.',
              );
            }
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.border),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 760),
                  child: DataTable(
                    headingRowColor: WidgetStateProperty.all(
                      const Color(0xFFF8FAFC),
                    ),
                    columnSpacing: 28,
                    columns: [
                      for (final field in fields)
                        DataColumn(
                          label: Text(
                            _fieldLabel(field),
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      const DataColumn(label: Text('Actions')),
                    ],
                    rows: [
                      for (final document in filtered)
                        DataRow(
                          cells: [
                            for (final field in fields)
                              DataCell(
                                Text(
                                  document.data()[field]?.toString() ?? '-',
                                  style: TextStyle(
                                    fontWeight: field == fields.first
                                        ? FontWeight.w700
                                        : FontWeight.w400,
                                  ),
                                ),
                              ),
                            DataCell(
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    tooltip: 'View',
                                    onPressed: () => _viewMap(document.data()),
                                    icon: const Icon(
                                      Icons.visibility_outlined,
                                      size: 18,
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Edit',
                                    onPressed: () => _firestoreDialog(
                                      collection,
                                      title,
                                      fields,
                                      documentId: document.id,
                                      initial: document.data(),
                                    ),
                                    icon: const Icon(
                                      Icons.edit_outlined,
                                      size: 18,
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Delete',
                                    onPressed: () => _deleteRecord(
                                      collection,
                                      document.id,
                                      document
                                              .data()[fields.first]
                                              ?.toString() ??
                                          title,
                                    ),
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      size: 18,
                                      color: Colors.redAccent,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _message(String title, String message, {bool isError = false}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        children: [
          Icon(
            isError ? Icons.cloud_off_outlined : Icons.inventory_2_outlined,
            size: 38,
            color: isError ? Colors.redAccent : AppTheme.muted,
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              color: AppTheme.navy,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppTheme.muted),
          ),
        ],
      ),
    );
  }

  String _fieldLabel(String field) {
    final words = field.replaceAllMapped(
      RegExp(r'([a-z])([A-Z])'),
      (match) => '${match.group(1)} ${match.group(2)}',
    );
    return words.isEmpty ? words : words[0].toUpperCase() + words.substring(1);
  }

  void _firestoreDialog(
    String collection,
    String title,
    List<String> fields, {
    String? documentId,
    Map<String, dynamic>? initial,
  }) {
    final controllers = {
      for (final field in fields)
        field: TextEditingController(text: initial?[field]?.toString() ?? ''),
    };
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(documentId == null ? 'Add $title' : 'Edit $title'),
        content: SizedBox(
          width: 460,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final field in fields) ...[
                  TextField(
                    controller: controllers[field],
                    decoration: InputDecoration(labelText: _fieldLabel(field)),
                  ),
                  const SizedBox(height: 12),
                ],
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              final data = {
                for (final field in fields)
                  field: controllers[field]!.text.trim(),
              };
              if (data.values.any((value) => value.isEmpty)) {
                _snack('All fields are required');
                return;
              }
              try {
                if (documentId == null) {
                  await FirestoreRepository.instance.add(collection, data);
                } else {
                  await FirestoreRepository.instance.update(
                    collection,
                    documentId,
                    data,
                  );
                }
                if (dialogContext.mounted) Navigator.pop(dialogContext);
                _snack(
                  documentId == null
                      ? '$title record created'
                      : '$title record updated',
                );
              } on FirebaseException catch (error) {
                _snack(error.message ?? 'Firestore operation failed');
              } catch (_) {
                _snack('Firestore operation failed');
              } finally {
                for (final controller in controllers.values) {
                  controller.dispose();
                }
              }
            },
            child: Text(documentId == null ? 'Save' : 'Update'),
          ),
        ],
      ),
    );
  }

  void _deleteRecord(String collection, String documentId, String label) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Confirm delete'),
        content: Text('Delete $label? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () async {
              try {
                await FirestoreRepository.instance.delete(
                  collection,
                  documentId,
                );
                if (dialogContext.mounted) Navigator.pop(dialogContext);
                _snack('$label deleted');
              } on FirebaseException catch (error) {
                _snack(error.message ?? 'Delete failed');
              } catch (_) {
                _snack('Delete failed');
              }
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _viewMap(Map<String, dynamic> values) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Record details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final entry in values.entries)
              if (!entry.key.contains('At'))
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 130,
                        child: Text(
                          _fieldLabel(entry.key),
                          style: const TextStyle(
                            color: AppTheme.muted,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          entry.value?.toString() ?? '-',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                ),
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _analytics() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Reports & Analytics',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppTheme.navy,
          ),
        ),
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, constraints) {
            final count = constraints.maxWidth > 900
                ? 3
                : constraints.maxWidth > 600
                ? 2
                : 1;
            return GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: count,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 1.55,
              children: [
                _metricTile('Patient admissions', '+18.4%', AppTheme.blue),
                _metricTile('Average stay', '3.2 days', AppTheme.teal),
                _metricTile('Bed occupancy', '78.6%', AppTheme.green),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _metricTile(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: AppTheme.muted)),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _profile() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'User Profile',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppTheme.navy,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.border),
          ),
          child: const Row(
            children: [
              CircleAvatar(
                radius: 42,
                backgroundImage: AssetImage('assets/images/photo4.jpg'),
              ),
              SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Alex Morgan',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Hospital Administrator',
                      style: TextStyle(color: AppTheme.muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _settings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Settings',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppTheme.navy,
          ),
        ),
        const SizedBox(height: 20),
        for (final item in const [
          'Hospital information',
          'Notification preferences',
          'Security and access',
          'Integrations',
          'System backup',
        ])
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.border),
            ),
            child: ListTile(
              leading: const Icon(Icons.tune_outlined, color: AppTheme.blue),
              title: Text(
                item,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _snack('$item settings opened'),
            ),
          ),
      ],
    );
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}
