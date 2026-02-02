import 'dart:async';
import 'package:flutter/material.dart';
// import 'package:saarthi_ai_app/components/RoutePlanner.dart'
import 'package:flutter_project/ui/routeplanner.dart';

// === Enums ===
enum Condition { none, adhd, autism }
enum Severity { mild, moderate, severe }

// === User profile model ===
class UserProfile {
  final String name;
  final int age;
  final Condition condition;
  final Severity severity;

  UserProfile({
    required this.name,
    required this.age,
    required this.condition,
    required this.severity,
  });
}

// === ProfileForm Widget with SplashScreen ===
class ProfileForm extends StatefulWidget {
  final void Function(UserProfile profile)? onSubmit;

  const ProfileForm({super.key, this.onSubmit});

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  bool showSplash = true; // Splash screen toggle
  final _formKey = GlobalKey<FormState>();

  String name = "Rohan Sharma";
  int age = 28;
  Condition condition = Condition.none;
  Severity severity = Severity.mild;

  @override
  void initState() {
    super.initState();

    // Show splash screen for 3 seconds
    Timer(const Duration(seconds: 5), () {
      setState(() {
        showSplash = false;
      });
    });
  }

  void _handleSubmit() {
    if (_formKey.currentState!.validate()) {
      final profile = UserProfile(
        name: name,
        age: age,
        condition: condition,
        severity: severity,
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RoutePlanner(profile: profile),
        ),
      );
    }
  }


  LinearGradient get _buttonGradient {
    switch (condition) {
      case Condition.adhd:
        return const LinearGradient(colors: [Color(0xFF8EC5FC), Color(0xFF90F7EC)]);
      case Condition.autism:
        return const LinearGradient(colors: [Color(0xFFD3D3D3), Color(0xFFA9BCD0)]);
      default:
        return const LinearGradient(colors: [Color(0xFF8B5CF6), Color(0xFFA855F7)]);
    }
  }

  Color get _iconColor {
    switch (condition) {
      case Condition.adhd:
        return const Color(0xFF42A5F5);
      case Condition.autism:
        return const Color(0xFF78909C);
      default:
        return Colors.purpleAccent;
    }
  }

  Color get _textColor {
    switch (condition) {
      case Condition.adhd:
        return Colors.lightBlueAccent;
      case Condition.autism:
        return Colors.grey[400]!;
      default:
        return Colors.white;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (showSplash) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // // Replace this with your actual Saarthi logo
              // Image.asset(
              //   // 'assets/logo.png',
              //   width: 150,
              //   height: 150,
              // ),
              const SizedBox(height: 24),
              const Text(
                "Saarthi AI Driving Assistant",
                style: TextStyle(
                    fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      );
    }

    // === Actual Profile Form ===
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Top Icon + Title
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  border: Border.all(color: _iconColor.withOpacity(0.2)),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Icon(Icons.directions_car, color: _iconColor, size: 40),
              ),
              const SizedBox(height: 16),
              Text(
                "Driver Profile",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: _textColor,
                ),
              ),
              Text(
                "Personalize your driving experience.",
                style: TextStyle(color: _textColor.withOpacity(0.6)),
              ),
              const SizedBox(height: 32),

              // Form Fields
              Expanded(
                child: Form(
                  key: _formKey,
                  child: ListView(
                    children: [
                      _InputField(
                        label: "Name",
                        labelColor: _textColor.withOpacity(0.7),
                        child: TextFormField(
                          initialValue: name,
                          style: TextStyle(color: _textColor),
                          decoration: _inputDecoration(),
                          onChanged: (v) => setState(() => name = v),
                          validator: (v) =>
                          v == null || v.isEmpty ? "Enter your name" : null,
                        ),
                      ),
                      const SizedBox(height: 20),
                      _InputField(
                        label: "Age",
                        labelColor: _textColor.withOpacity(0.7),
                        child: TextFormField(
                          initialValue: age.toString(),
                          keyboardType: TextInputType.number,
                          style: TextStyle(color: _textColor),
                          decoration: _inputDecoration(),
                          onChanged: (v) => setState(() => age = int.tryParse(v) ?? age),
                        ),
                      ),
                      const SizedBox(height: 20),
                      _InputField(
                        label: "Condition",
                        labelColor: _textColor.withOpacity(0.7),
                        child: DropdownButtonFormField<Condition>(
                          value: condition,
                          dropdownColor: const Color(0xFF1E1E1E),
                          style: TextStyle(color: _textColor),
                          decoration: _inputDecoration(),
                          items: Condition.values.map((c) {
                            return DropdownMenuItem(
                              value: c,
                              child: Text(c.name.toUpperCase()),
                            );
                          }).toList(),
                          onChanged: (v) => setState(() => condition = v ?? Condition.none),
                        ),
                      ),
                      const SizedBox(height: 20),
                      _InputField(
                        label: "Severity",
                        labelColor: _textColor.withOpacity(0.7),
                        child: DropdownButtonFormField<Severity>(
                          value: severity,
                          dropdownColor: const Color(0xFF1E1E1E),
                          style: TextStyle(color: _textColor),
                          decoration: _inputDecoration(),
                          onChanged: condition == Condition.none
                              ? null
                              : (v) => setState(() => severity = v ?? Severity.mild),
                          items: Severity.values.map((s) {
                            return DropdownMenuItem(
                              value: s,
                              child: Text(s.name.toUpperCase()),
                            );
                          }).toList(),
                        ),
                      ),
                      const SizedBox(height: 40),

                      // Gradient Button
                      Container(
                        decoration: BoxDecoration(
                          gradient: _buttonGradient,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ElevatedButton(
                          onPressed: _handleSubmit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: _iconColor.withOpacity(0.3),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            "Save & Continue",
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xFF1E1E1E),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey.shade700),
        borderRadius: BorderRadius.circular(10),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: _iconColor),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}

// Reusable input wrapper
class _InputField extends StatelessWidget {
  final String label;
  final Widget child;
  final Color? labelColor;

  const _InputField({required this.label, required this.child, this.labelColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                color: labelColor ?? Colors.grey, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}
