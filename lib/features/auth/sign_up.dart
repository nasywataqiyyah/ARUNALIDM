import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../services/auth_service.dart';
import '../../services/school_service.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _dateOfBirthController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();
  final SchoolService _schoolService = SchoolService();
  bool _loading = false;
  String? _error;
  DateTime? _selectedDob;
  bool _obscurePassword = true;
  String _selectedRole = 'student';
  String? _selectedSchoolId;
  String? _selectedClassId;

  static const List<String> _roleOptions = <String>['student', 'teacher'];

  String _formatDate(DateTime date) {
    String two(int v) => v < 10 ? '0$v' : '$v';
    return '${date.year}-${two(date.month)}-${two(date.day)}';
  }

  Future<void> _pickDateOfBirth() async {
    final DateTime now = DateTime.now();
    final DateTime initial = DateTime(2001, 06, 04);
    final DateTime firstDate = DateTime(1900);
    final DateTime lastDate = now;
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDob ?? initial,
      firstDate: firstDate,
      lastDate: lastDate,
      helpText: 'Select date of birth',
    );
    if (picked != null) {
      setState(() {
        _selectedDob = picked;
        _dateOfBirthController.text = _formatDate(picked);
      });
    }
  }

  Future<void> _handleSignUp() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      if (_firstNameController.text.trim().isEmpty) {
        setState(() => _error = 'Please enter your first name');
        return;
      }
      if (_lastNameController.text.trim().isEmpty) {
        setState(() => _error = 'Please enter your last name');
        return;
      }
      if (_dateOfBirthController.text.trim().isEmpty) {
        setState(() => _error = 'Please select your date of birth');
        return;
      }
      if (_emailController.text.trim().isEmpty) {
        setState(() => _error = 'Please enter your email');
        return;
      }
      if (_passwordController.text.trim().isEmpty) {
        setState(() => _error = 'Please enter your password');
        return;
      }

      if (_selectedSchoolId == null) {
        setState(() => _error = 'Please select your school');
        return;
      }

      if (_selectedRole == 'student' && _selectedClassId == null) {
        setState(() => _error = 'Please select your class detail');
        return;
      }

      await _authService.signUp(
        firstName: _firstNameController.text,
        lastName: _lastNameController.text,
        dateOfBirth: _dateOfBirthController.text,
        email: _emailController.text,
        password: _passwordController.text,
        role: _selectedRole,
        schoolId: _selectedSchoolId,
        classId: _selectedRole == 'student' ? _selectedClassId : null,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Akun berhasil dibuat, silakan masuk')),
        );
        Navigator.of(context).pop();
      }
    } on FirebaseAuthException catch (e) {
      setState(() => _error = e.message);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B83A7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF3B83A7),
        centerTitle: true,
        elevation: 0,
        automaticallyImplyLeading: true,
        title: const Text(
          'Buat Akun Baru',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _firstNameController,
              decoration: InputDecoration(
                labelText: 'Nama Depan',
                filled: true,
                fillColor: const Color(0xFF6EC1E4),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _lastNameController,
              decoration: InputDecoration(
                labelText: 'Nama Belakang',
                filled: true,
                fillColor: const Color(0xFF6EC1E4),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _dateOfBirthController,
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'Tanggal Lahir',
                hintText: 'YYYY-MM-DD',
                filled: true,
                fillColor: const Color(0xFF6EC1E4),
                suffixIcon: const Icon(Icons.calendar_today),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onTap: _pickDateOfBirth,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _selectedRole,
              decoration: InputDecoration(
                labelText: 'Peran',
                filled: true,
                fillColor: const Color(0xFF6EC1E4),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              isExpanded: true,
              items: _roleOptions.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value == 'student' ? 'Siswa' : 'Guru'),
                );
              }).toList(),
              onChanged: (String? value) {
                setState(() {
                  _selectedRole = value ?? 'student';
                });
              },
            ),
            const SizedBox(height: 12),
            StreamBuilder<List<School>>(
              stream: _schoolService.watchSchools(),
              builder:
                  (BuildContext context, AsyncSnapshot<List<School>> snapshot) {
                    final bool loading =
                        snapshot.connectionState == ConnectionState.waiting;
                    final List<School> schools =
                        snapshot.data ?? const <School>[];
                    final bool hasSelectedInList = schools.any(
                      (School s) => s.id == _selectedSchoolId,
                    );
                    final String? effectiveValue = hasSelectedInList
                        ? _selectedSchoolId
                        : null;
                    return DropdownButtonFormField<String>(
                      initialValue: effectiveValue,
                      decoration: InputDecoration(
                        labelText: 'Sekolah',
                        filled: true,
                        fillColor: const Color(0xFF6EC1E4),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      hint: const Text('Pilih sekolah'),
                      isExpanded: true,
                      items: schools
                          .map(
                            (School s) => DropdownMenuItem<String>(
                              value: s.id,
                              child: Text(s.name),
                            ),
                          )
                          .toList(),
                      onChanged: (loading || schools.isEmpty)
                          ? null
                          : (String? value) {
                              setState(() {
                                _selectedSchoolId = value;
                                _selectedClassId =
                                    null; // reset class when school changes
                              });
                            },
                    );
                  },
            ),
            if (_selectedRole == 'student') ...[
              const SizedBox(height: 12),
              if (_selectedSchoolId == null)
                DropdownButtonFormField<String>(
                  initialValue: null,
                  decoration: InputDecoration(
                    labelText: 'Kelas',
                    filled: true,
                    fillColor: const Color(0xFF6EC1E4),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  hint: const Text('Pilih sekolah terlebih dahulu'),
                  isExpanded: true,
                  items: const <DropdownMenuItem<String>>[],
                  onChanged: null,
                )
              else
                StreamBuilder<List<SchoolClass>>(
                  stream: _schoolService.watchClasses(
                    schoolId: _selectedSchoolId,
                  ),
                  builder:
                      (
                        BuildContext context,
                        AsyncSnapshot<List<SchoolClass>> snapshot,
                      ) {
                        final bool loading =
                            snapshot.connectionState == ConnectionState.waiting;
                        final List<SchoolClass> classes =
                            snapshot.data ?? const <SchoolClass>[];
                        final bool hasSelectedInList = classes.any(
                          (SchoolClass c) => c.id == _selectedClassId,
                        );
                        final String? effectiveValue = hasSelectedInList
                            ? _selectedClassId
                            : null;
                        return DropdownButtonFormField<String>(
                          initialValue: effectiveValue,
                          decoration: InputDecoration(
                            labelText: 'Kelas',
                            filled: true,
                            fillColor: const Color(0xFF6EC1E4),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          hint: const Text('Pilih kelas'),
                          isExpanded: true,
                          items: classes
                              .map(
                                (SchoolClass c) => DropdownMenuItem<String>(
                                  value: c.id,
                                  child: Text(c.name),
                                ),
                              )
                              .toList(),
                          onChanged: (loading || classes.isEmpty)
                              ? null
                              : (String? value) {
                                  setState(() {
                                    _selectedClassId = value;
                                  });
                                },
                        );
                      },
                ),
            ],
            const SizedBox(height: 12),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                filled: true,
                fillColor: const Color(0xFF6EC1E4),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(
                labelText: 'Password',
                filled: true,
                fillColor: const Color(0xFF6EC1E4),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                    color: Colors.black54,
                  ),
                  onPressed: () => setState(() {
                    _obscurePassword = !_obscurePassword;
                  }),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              obscureText: _obscurePassword,
            ),
            const SizedBox(height: 12),
            if (_error != null)
              Text(
                _error!,
                style: const TextStyle(color: Colors.red, fontSize: 16),
              ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF3B83A7),
                ),
                onPressed: _loading ? null : _handleSignUp,
                child: _loading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Color(0xFF3B83A7),
                          ),
                        ),
                      )
                    : const Text(
                        'Daftar',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
