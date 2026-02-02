import 'package:flutter/material.dart';
// import 'package:saarthi_ai_app/components/NavigationPage.dart';
import 'package:flutter_project/ui/profileform.dart';
import 'package:flutter_project/ui/navigationpage.dart';

class RoutePlanner extends StatefulWidget {
  final UserProfile profile;

  const RoutePlanner({super.key, required this.profile});


  @override
  _RoutePlannerState createState() => _RoutePlannerState();
}

class _RoutePlannerState extends State<RoutePlanner> {
  final TextEditingController _sourceController =
  TextEditingController(text: "Borivali, Mumbai");
  final TextEditingController _destinationController =
  TextEditingController(text: "International Airport, Mumbai");

  void _submitRoute() {
    final source = _sourceController.text.trim();
    final destination = _destinationController.text.trim();

    if (source.isEmpty || destination.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter both source and destination')),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NavigationPage(
          profile: widget.profile,
          source: source,
          destination: destination,
        ),
      ),
    );

  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: Colors.grey[300], fontSize: 18),
      filled: true,
      fillColor: const Color(0xFF2C2C2C),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.grey, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1F1F1F),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2C2C2C),
        title: const Text('Plan Your Route', style: TextStyle(fontSize: 22)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.directions_car, size: 80, color: Colors.grey[400]),
                const SizedBox(height: 16),
                const Text(
                  'Enter Your Route',
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                const SizedBox(height: 8),
                Text(
                  'Plan your trip easily',
                  style: TextStyle(color: Colors.grey[400], fontSize: 18),
                ),
                const SizedBox(height: 32),
                TextField(
                  controller: _sourceController,
                  style: TextStyle(color: Colors.grey[100], fontSize: 18),
                  decoration: _inputDecoration('Source'),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _destinationController,
                  style: TextStyle(color: Colors.grey[100], fontSize: 18),
                  decoration: _inputDecoration('Destination'),
                ),
                const SizedBox(height: 40),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                        colors: [Color(0xFF555555), Color(0xFF888888)]),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ElevatedButton(
                    onPressed: _submitRoute,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.black.withOpacity(0.3),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text(
                      'Submit',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
