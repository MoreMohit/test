// // lib/agents/ui_agent.dart
// import 'package:flutter/services.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../state/driver_state.dart';
// import 'package:google_fonts/google_fonts.dart';
//
//
// class UIAgent extends ConsumerWidget {
//   const UIAgent({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final driverState = ref.watch(driverStateProvider);
//     final notifier = ref.read(driverStateProvider.notifier);
//
//     final bool isStressed = driverState.stressLevel > 60.0;
//
//     // Theme selection (before animation)
//     Color background = isStressed ? Colors.black : Colors.white;
//     Color textColor = isStressed ? Colors.white : Colors.black;
//
//     // High-contrast override
//     if (driverState.highContrast) {
//       background = Colors.black;
//       textColor = Colors.yellow;
//     }
//
//     final double baseFontSize = isStressed ? 22.0 : 16.0;
//
//     // final bool showMinimal =
//     //     driverState.minimalMode &&
//     //         (driverState.profile == 'ADHD' ||
//     //         driverState.profile == 'Autism');
//
//     final bool showMinimal = driverState.minimalMode;
//
//
//
//     // Animated background fade
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 600),
//       curve: Curves.easeInOut,
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           colors: isStressed
//               ? [
//             Colors.red.shade900,
//             Colors.black,
//           ]
//               : [
//             Colors.white,
//             Colors.blue.shade50,
//           ],
//         ),
//       ),
//       child: Scaffold(
//         backgroundColor: Colors.transparent,
//         appBar: AppBar(
//           title: Text(
//             "UI Agent (Adaptive Interface)",
//             style: TextStyle(color: textColor),
//           ),
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           iconTheme: IconThemeData(color: textColor),
//         ),
//
//         body: SafeArea(
//           child: Column(
//             children: [
//
//               // ----- TOP ALIGNED CONTENT -----
//               Expanded(
//                 child: SingleChildScrollView(
//                   child: Padding(
//                     padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
//                     child: Container(
//                       padding: const EdgeInsets.all(24),
//                       decoration: BoxDecoration(
//                         color: background.withOpacity(0.9),
//                         borderRadius: BorderRadius.circular(22),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.15),
//                             blurRadius: 18,
//                             offset: const Offset(0, 6),
//                           )
//                         ],
//                       ),
//
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//
//                           // ---- PROFILE DISPLAY ----
//                           AnimatedDefaultTextStyle(
//                             duration: const Duration(milliseconds: 400),
//                             style: GoogleFonts.inter(
//                               fontSize: baseFontSize + 4,
//                               color: textColor,
//                               fontWeight: FontWeight.w800,
//                             ),
//                             child: Text("Driver Profile: ${driverState.profile}"),
//                           ),
//
//                           const SizedBox(height: 10),
//
//                           AnimatedDefaultTextStyle(
//                             duration: const Duration(milliseconds: 400),
//                             style: GoogleFonts.inter(
//                               fontSize: baseFontSize,
//                               color: textColor.withOpacity(0.9),
//                               fontWeight: FontWeight.w600,
//                             ),
//                             child: Text(
//                               "Stress Level: ${driverState.stressLevel.toStringAsFixed(1)}",
//                             ),
//                           ),
//
//                           if (!showMinimal) ...[
//                             const SizedBox(height: 16),
//                             AnimatedContainer(
//                               duration: const Duration(milliseconds: 500),
//                               curve: Curves.easeOut,
//                               child: LinearProgressIndicator(
//                                 value: driverState.stressLevel / 100.0,
//                                 minHeight: 12,
//                                 backgroundColor: driverState.highContrast
//                                     ? Colors.white24
//                                     : Colors.grey.shade300,
//                                 valueColor: AlwaysStoppedAnimation<Color>(
//                                   driverState.highContrast
//                                       ? Colors.yellow
//                                       : (isStressed ? Colors.red : Colors.green),
//                                 ),
//                               ),
//                             ),
//                           ],
//
//
//                           const SizedBox(height: 32),
//
//                           // ---- CONTROLS ----
//                           Wrap(
//                             spacing: 16,
//                             runSpacing: 12,
//                             alignment: WrapAlignment.center,
//                             children: [
//                               ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.red.shade600,
//                                   foregroundColor: Colors.white,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(16),
//                                   ),
//                                   padding: const EdgeInsets.symmetric(
//                                       horizontal: 24, vertical: 12),
//                                 ),
//                                 onPressed: () {
//                                   notifier.setStress(80);
//                                   HapticFeedback.mediumImpact(); // vibrate
//                                 },
//                                 child: const Text("Simulate Stress"),
//                               ),
//                               ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.green.shade600,
//                                   foregroundColor: Colors.white,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(16),
//                                   ),
//                                   padding: const EdgeInsets.symmetric(
//                                       horizontal: 24, vertical: 12),
//                                 ),
//                                 onPressed: () {
//                                   notifier.setStress(20);
//                                   HapticFeedback.selectionClick();
//                                 },
//                                 child: const Text("Calm Down"),
//                               ),
//                               ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.blueGrey.shade700,
//                                   foregroundColor: Colors.white,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(16),
//                                   ),
//                                   padding: const EdgeInsets.symmetric(
//                                       horizontal: 24, vertical: 12),
//                                 ),
//                                 onPressed: () {
//                                   notifier.state = driverState.copyWith(
//                                     minimalMode: !driverState.minimalMode,
//                                   );
//                                 },
//                                 child: Text(driverState.minimalMode
//                                     ? "Disable Minimal UI"
//                                     : "Enable Minimal UI"),
//                               ),
//
//                               ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.orange.shade700,
//                                   foregroundColor: Colors.white,
//                                 ),
//                                 onPressed: () {
//                                   notifier.stopAutoStress();
//                                 },
//                                 child: const Text("Pause Auto Stress"),
//                               ),
//
//                               ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.blue.shade700,
//                                   foregroundColor: Colors.white,
//                                 ),
//                                 onPressed: () {
//                                   notifier.startAutoStress();
//                                 },
//                                 child: const Text("Resume Auto Stress"),
//                               ),
//
//                             ],
//                           ),
//
//                           const SizedBox(height: 28),
//
//                           // ---- SLIDER ----
//                           Text(
//                             "Adjust Stress",
//                             style: GoogleFonts.inter(
//                               fontSize: 14,
//                               color: textColor,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           Slider(
//                             min: 0,
//                             max: 100,
//                             value: driverState.stressLevel,
//                             onChanged: notifier.setStress,
//                           ),
//
//                           const SizedBox(height: 22),
//
//                           // ---- PROFILE + CONTRAST ----
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               DropdownButton<String>(
//                                 value: driverState.profile,
//                                 dropdownColor: background,
//                                 items: const [
//                                   DropdownMenuItem(
//                                       value: 'ADHD', child: Text('ADHD')),
//                                   DropdownMenuItem(
//                                       value: 'Autism', child: Text('Autism')),
//                                 ],
//                                 onChanged: (p) => notifier.applyProfilePreset(p!),
//                               ),
//                               const SizedBox(width: 20),
//                               Column(
//                                 children: [
//                                   Text(
//                                     "High Contrast",
//                                     style: GoogleFonts.inter(
//                                       fontSize: 13,
//                                       color: textColor,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                                   Switch(
//                                     value: driverState.highContrast,
//                                     onChanged: notifier.toggleContrast,
//                                   ),
//                                 ],
//                               )
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//
//               // ---- STICKY BOTTOM PROMPT BOX ----
//               Padding(
//                 padding: const EdgeInsets.only(bottom: 20),
//                 child: buildPromptBox(isStressed, textColor),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//
//   }
//
//   // --- PROMPT BOX W/ SMALL BREATHING ANIMATION ---
//   Widget buildPromptBox(bool isStressed, Color textColor) {
//     final prompt = isStressed
//         ? "Take a deep breath. You're doing great."
//         : "All good. Stay focused and relaxed.";
//
//     return AnimatedScale(
//       duration: const Duration(milliseconds: 600),
//       scale: isStressed ? 1.05 : 1.0,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 400),
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//         margin: const EdgeInsets.only(top: 30),
//         decoration: BoxDecoration(
//           color: isStressed ? Colors.red.shade700 : Colors.blue.shade600,
//           borderRadius: BorderRadius.circular(18),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.25),
//               blurRadius: 12,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Text(
//           prompt,
//           textAlign: TextAlign.center,
//           style: const TextStyle(
//             fontSize: 16,
//             color: Colors.white,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ),
//     );
//   }
// }
