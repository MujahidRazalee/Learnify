import 'package:flutter/material.dart';
import '../BalqisP/auth_service.dart';
import '../BalqisP/home_page.dart';
import 'package:intl/intl.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final AuthService _authService = AuthService();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _icController = TextEditingController();
  final TextEditingController _hpController = TextEditingController();
  final TextEditingController _addressNoController = TextEditingController();
  final TextEditingController _street1Controller = TextEditingController();
  final TextEditingController _street2Controller = TextEditingController();
  final TextEditingController _postcodeController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();

  DateTime? _selectedDate;
  String? _selectedLevel;
  String _selectedGender = '-';
  bool _isLoading = false;

  final List<String> _levels = ['Form 3', 'Form 4', 'Form 5'];
  final List<String> _genders = ['-', 'Male', 'Female'];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _dobController.dispose();
    _icController.dispose();
    _hpController.dispose();
    _addressNoController.dispose();
    _street1Controller.dispose();
    _street2Controller.dispose();
    _postcodeController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 6)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dobController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  Future<void> _registerUser() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final name = _nameController.text.trim();
      final email = _emailController.text.trim();
      final phone = _hpController.text.trim();
      final level = _selectedLevel ?? 'Form 5';

      await _authService.registerWithEmail(
        email: email,
        password: _passwordController.text.trim(),
        name: name,
        phone: phone,
        additionalProfileData: {
          'dob': _dobController.text.trim(),
          'ic': _icController.text.trim(),
          'level': level,
          'gender': _selectedGender,
          'address': {
            'no': _addressNoController.text.trim(),
            'street1': _street1Controller.text.trim(),
            'street2': _street2Controller.text.trim(),
            'postcode': _postcodeController.text.trim(),
            'city': _cityController.text.trim(),
            'state': _stateController.text.trim(),
          },
        },
      );

      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => MainNavigation(
              userName: name,
              userEmail: email,
              userPhone: phone,
              userLevel: level,
            ),
          ),
          (route) => false,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: colorScheme.primary,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 40),
                  decoration: BoxDecoration(
                    color: colorScheme.primary,
                    borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Center(
                          child: Text(
                            'Register As New User',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel("Full Name *", theme),
                        _buildTextField(_nameController, "Type Your Name Here", theme),

                        _buildLabel("Email Address *", theme),
                        _buildTextField(_emailController, "Type Email Address Here", theme),

                        _buildLabel("Password *", theme),
                        _buildTextField(_passwordController, "Type Password Here", theme, isPassword: true),
                        
                        _buildLabel("Date of Birth *", theme),
                        _buildDatePickerField(theme),

                        _buildLabel("IC No. *", theme),
                        _buildTextField(_icController, "Type IC No. Here", theme, isNumeric: true),

                        _buildLabel("Level *", theme),
                        _buildDropdownField(_levels, _selectedLevel, (val) => setState(() => _selectedLevel = val), "Select Level", theme),

                        _buildLabel("Gender", theme),
                        _buildDropdownField(_genders, _selectedGender, (val) => setState(() => _selectedGender = val!), "", theme),

                        _buildLabel("Hp No. *", theme),
                        _buildTextField(_hpController, "Type Hp. No. Here", theme, isNumeric: true),

                        _buildLabel("Address No. *", theme),
                        _buildTextField(_addressNoController, "Type Address No. Here", theme),

                        _buildLabel("Address Street 1 *", theme),
                        _buildTextField(_street1Controller, "Type Address Street 1 Here", theme),

                        _buildLabel("Address Street 2", theme),
                        _buildTextField(_street2Controller, "Type Address Street 2 Here", theme, isRequired: false),

                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildLabel("Postcode *", theme),
                                  _buildTextField(_postcodeController, "Type Postcode Here", theme, isNumeric: true),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildLabel("City *", theme),
                                  _buildTextField(_cityController, "Type City Here", theme),
                                ],
                              ),
                            ),
                          ],
                        ),

                        _buildLabel("State *", theme),
                        _buildTextField(_stateController, "Type State Here", theme),

                        const SizedBox(height: 30),

                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _registerUser,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: colorScheme.primary,
                              foregroundColor: colorScheme.onPrimary,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: _isLoading 
                              ? const CircularProgressIndicator(color: Colors.white)
                              : const Text(
                                  'Registration Done',
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                          ),
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_isLoading)
            Container(
              color: Colors.black26,
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }

  Widget _buildLabel(String label, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, top: 12.0),
      child: Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface)),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint, ThemeData theme, {bool isNumeric = false, bool isRequired = true, bool isPassword = false}) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      style: TextStyle(color: theme.colorScheme.onSurface),
      keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: theme.hintColor),
        filled: true,
        fillColor: theme.colorScheme.surface,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: theme.dividerColor)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: theme.dividerColor.withOpacity(0.1))),
      ),
      validator: (value) {
        if (isRequired && (value == null || value.isEmpty)) return 'Required';
        if (isPassword && value != null && value.length < 6) return 'Password must be at least 6 characters';
        return null;
      },
    );
  }

  Widget _buildDatePickerField(ThemeData theme) {
    return TextFormField(
      controller: _dobController,
      readOnly: true,
      onTap: () => _selectDate(context),
      style: TextStyle(color: theme.colorScheme.onSurface),
      decoration: InputDecoration(
        hintText: "Select Date",
        hintStyle: TextStyle(color: theme.hintColor),
        filled: true,
        fillColor: theme.colorScheme.surface,
        suffixIcon: Icon(Icons.calendar_today, color: theme.colorScheme.primary),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: theme.dividerColor)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: theme.dividerColor.withOpacity(0.1))),
      ),
      validator: (value) => (value == null || value.isEmpty) ? 'Required' : null,
    );
  }

  Widget _buildDropdownField(List<String> items, String? value, Function(String?) onChanged, String hint, ThemeData theme) {
    return DropdownButtonFormField<String>(
      value: value,
      dropdownColor: theme.colorScheme.surface,
      style: TextStyle(color: theme.colorScheme.onSurface),
      items: items.map((e) => DropdownMenuItem(value: e, child: Text(e, style: TextStyle(color: theme.colorScheme.onSurface)))).toList(),
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: theme.hintColor),
        filled: true,
        fillColor: theme.colorScheme.surface,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: theme.dividerColor)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: theme.dividerColor.withOpacity(0.1))),
      ),
      validator: (value) => (hint != "" && (value == null || value.isEmpty)) ? 'Required' : null,
    );
  }
}
