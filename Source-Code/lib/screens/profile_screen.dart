import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Personal info form with input fields, dropdowns, and clear validation
/// error messages for scheme comparison.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _incomeController = TextEditingController();
  final _districtController = TextEditingController();

  String? _selectedGender;
  String? _selectedOccupation;
  String? _selectedState;
  bool _hasValidationError = false;

  static const List<String> _genders = [
    'Female',
    'Male',
    'Other',
    'Prefer not to say',
  ];

  static const List<String> _occupations = [
    'Student',
    'Salaried',
    'Self-Employed',
    'Farmer',
    'Business Owner',
    'Unemployed',
    'Retired',
  ];

  static const List<String> _states = [
    'Andhra Pradesh',
    'Delhi',
    'Gujarat',
    'Karnataka',
    'Kerala',
    'Maharashtra',
    'Tamil Nadu',
    'Telangana',
    'Uttar Pradesh',
    'West Bengal',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _incomeController.dispose();
    _districtController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    final isValid = _formKey.currentState?.validate() ?? false;
    setState(() => _hasValidationError = !isValid);
    if (!isValid) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Personal info saved for scheme comparison'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Personal Info')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
            children: [
              // Profile Header Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: AppTheme.obsidianBlack,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppTheme.gold, width: 1.5),
                        ),
                        child: const Icon(
                          Icons.person_rounded,
                          color: AppTheme.gold,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Personal Info Form',
                              style: textTheme.titleMedium,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Complete all fields to compare eligible schemes',
                              style: textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (_hasValidationError) ...[
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFDECEC),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFD93025)),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.error_outline_rounded,
                        color: Color(0xFFD93025),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Please fix the highlighted errors before continuing.',
                          style: TextStyle(
                            color: Color(0xFFB3261E),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 18),

              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  hintText: 'e.g. Swetha Kumar',
                  prefixIcon: Icon(Icons.badge_outlined),
                ),
                validator: (v) {
                  final value = v?.trim() ?? '';
                  if (value.isEmpty) return 'Full name is required';
                  if (value.length < 2) {
                    return 'Name must be at least 2 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _ageController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Age',
                        hintText: 'e.g. 24',
                        prefixIcon: Icon(Icons.cake_outlined),
                      ),
                      validator: (v) {
                        final value = v?.trim() ?? '';
                        if (value.isEmpty) return 'Age is required';
                        final age = int.tryParse(value);
                        if (age == null || age < 1 || age > 120) {
                          return 'Enter a valid age (1–120)';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _selectedGender,
                      decoration: const InputDecoration(
                        labelText: 'Gender',
                      ),
                      hint: const Text('Select'),
                      items: _genders
                          .map(
                            (g) => DropdownMenuItem(
                              value: g,
                              child: Text(g, overflow: TextOverflow.ellipsis),
                            ),
                          )
                          .toList(),
                      onChanged: (value) =>
                          setState(() => _selectedGender = value),
                      validator: (v) =>
                          v == null ? 'Please select gender' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              DropdownButtonFormField<String>(
                initialValue: _selectedOccupation,
                decoration: const InputDecoration(
                  labelText: 'Occupation',
                  prefixIcon: Icon(Icons.work_outline_rounded),
                ),
                hint: const Text('Select occupation'),
                items: _occupations
                    .map(
                      (o) => DropdownMenuItem(
                        value: o,
                        child: Text(o),
                      ),
                    )
                    .toList(),
                onChanged: (value) =>
                    setState(() => _selectedOccupation = value),
                validator: (v) =>
                    v == null ? 'Please select an occupation' : null,
              ),
              const SizedBox(height: 14),

              TextFormField(
                controller: _incomeController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Annual Income',
                  hintText: 'e.g. 450000',
                  prefixIcon: Icon(Icons.account_balance_wallet_outlined),
                ),
                validator: (v) {
                  final value = v?.trim() ?? '';
                  if (value.isEmpty) return 'Annual income is required';
                  final income = double.tryParse(value);
                  if (income == null || income < 0) {
                    return 'Enter a valid non-negative amount';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),

              DropdownButtonFormField<String>(
                initialValue: _selectedState,
                decoration: const InputDecoration(
                  labelText: 'State',
                  prefixIcon: Icon(Icons.map_outlined),
                ),
                hint: const Text('Select state'),
                items: _states
                    .map(
                      (s) => DropdownMenuItem(
                        value: s,
                        child: Text(s),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() => _selectedState = value),
                validator: (v) => v == null ? 'Please select a state' : null,
              ),
              const SizedBox(height: 14),

              TextFormField(
                controller: _districtController,
                decoration: const InputDecoration(
                  labelText: 'District',
                  hintText: 'e.g. Coimbatore',
                  prefixIcon: Icon(Icons.location_city_outlined),
                ),
                validator: (v) {
                  final value = v?.trim() ?? '';
                  if (value.isEmpty) return 'District is required';
                  return null;
                },
              ),
              const SizedBox(height: 24),

              FilledButton.icon(
                onPressed: _saveProfile,
                icon: const Icon(Icons.check_rounded),
                label: const Text('Save & Continue'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
