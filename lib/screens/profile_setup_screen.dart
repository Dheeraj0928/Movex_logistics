import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/primary_button.dart';
import '../widgets/primary_text_field.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final TextEditingController _nameController =
      TextEditingController(text: 'Mukesh Kumar Yadav');
  final TextEditingController _mobileController =
      TextEditingController(text: '8287556578');
  final TextEditingController _aadharController = TextEditingController();
  String _selectedRole = 'Supplier';
  DateTime? _selectedDate;

  final List<String> _roles = ['Customer', 'Supplier'];

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppTheme.primaryYellow,
              onPrimary: AppTheme.darkBackground,
              surface: AppTheme.darkCard,
              onSurface: AppTheme.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _showRolePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.darkCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: _roles.map((role) {
            return ListTile(
              title: Text(
                role,
                style: const TextStyle(color: AppTheme.white),
              ),
              onTap: () {
                setState(() {
                  _selectedRole = role;
                });
                Navigator.pop(context);
              },
            );
          }).toList(),
        );
      },
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    _aadharController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      appBar: AppBar(
        title: const Text(
          'Set Up Profile',
          style: TextStyle(
            color: AppTheme.darkBackground,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Center(
              child: Text(
                '1/2',
                style: TextStyle(
                  color: AppTheme.darkBackground,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Profile Picture
            Center(
              child: Column(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFF2F4F2F),
                      border: Border.all(
                        color: AppTheme.primaryYellow,
                        width: 4,
                      ),
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 60,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Profile Picture',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppTheme.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            // Full Name Field
            PrimaryTextField(
              label: 'Full Name',
              prefixIcon: Icons.person,
              controller: _nameController,
            ),
            const SizedBox(height: 20),
            // Mobile Number Field
            PrimaryTextField(
              label: 'Mobile Number',
              prefixIcon: Icons.phone,
              keyboardType: TextInputType.phone,
              controller: _mobileController,
            ),
            const SizedBox(height: 20),
            // Role Dropdown Field
            GestureDetector(
              onTap: _showRolePicker,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: AppTheme.darkCard,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppTheme.primaryYellow,
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.person,
                      color: AppTheme.primaryYellow,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        _selectedRole,
                        style: const TextStyle(
                          color: AppTheme.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.arrow_drop_down,
                      color: AppTheme.primaryYellow,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Date of Birth Field
            GestureDetector(
              onTap: () => _selectDate(context),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: AppTheme.darkCard,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppTheme.primaryYellow,
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      color: AppTheme.primaryYellow,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        _selectedDate != null
                            ? '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'
                            : 'Date of Birth',
                        style: TextStyle(
                          color: _selectedDate != null
                              ? AppTheme.white
                              : AppTheme.white.withOpacity(0.6),
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.arrow_drop_down,
                      color: AppTheme.primaryYellow,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Aadhar ID Field
            PrimaryTextField(
              label: 'Adhar ID',
              prefixIcon: Icons.badge,
              controller: _aadharController,
              suffixIcon: _aadharController.text.isNotEmpty
                  ? const Icon(
                      Icons.check_circle,
                      color: AppTheme.green,
                    )
                  : null,
            ),
            const SizedBox(height: 40),
            // Save Button
            PrimaryButton(
              text: 'Save',
              onPressed: () {
                // Handle save action
              },
            ),
          ],
        ),
      ),
    );
  }
}

