// // lib/state/driver_state.dart
// import 'dart:async';
// import 'package:flutter/foundation.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// @immutable
// class DriverState {
//   final String profile;       // e.g., "ADHD", "Autism", "Neurotypical"
//   final double stressLevel;   // 0..100
//   final bool highContrast;    // user preference toggle
//   final bool minimalMode;     // minimal UI for ADHD/Autism/PTSD
//
//   const DriverState({
//     required this.profile,
//     required this.stressLevel,
//     required this.highContrast,
//     required this.minimalMode,
//   });
//
//   DriverState copyWith({
//     String? profile,
//     double? stressLevel,
//     bool? highContrast,
//     bool? minimalMode,
//   }) {
//     return DriverState(
//       profile: profile ?? this.profile,
//       stressLevel: stressLevel ?? this.stressLevel,
//       highContrast: highContrast ?? this.highContrast,
//       minimalMode: minimalMode ?? this.minimalMode,
//     );
//   }
// }
//
// // -------------------------------------------------------
// // DRIVER STATE NOTIFIER
// // Handles: Profile presets + Stress auto-stream + Manual controls
// // -------------------------------------------------------
// class DriverStateNotifier extends Notifier<DriverState> {
//   Timer? _timer;
//   bool _increasing = true;
//   bool _autoStressEnabled = true;
//
//
//   @override
//   DriverState build() {
//     // Initial state used on app start
//     state = const DriverState(
//       profile: "ADHD",
//       stressLevel: 20.0,
//       highContrast: false,
//       minimalMode: true,
//     );
//
//     // Start mock stress input stream
//     _startMockStressStream();
//
//     return state;
//   }
//
//   // ------------------------------------
//   // Automatic Stress Oscillation Stream
//   // ------------------------------------
//   // void _startMockStressStream() {
//   //   _timer?.cancel();
//   //   _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//   //     double s = state.stressLevel;
//   //
//   //     // Smooth stress up/down oscillation
//   //     if (_increasing) {
//   //       s += 7;
//   //       if (s >= 95) _increasing = false;
//   //     } else {
//   //       s -= 6;
//   //       if (s <= 15) _increasing = true;
//   //     }
//   //
//   //     state = state.copyWith(stressLevel: s);
//   //   });
//   // }
//
//   void _startMockStressStream() {
//     _timer?.cancel();
//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (!_autoStressEnabled) return;
//
//       double s = state.stressLevel;
//
//       if (_increasing) {
//         s += 7;
//         if (s >= 95) _increasing = false;
//       } else {
//         s -= 6;
//         if (s <= 15) _increasing = true;
//       }
//
//       state = state.copyWith(stressLevel: s);
//     });
//   }
//
//   void stopAutoStress() {
//     _autoStressEnabled = false;
//   }
//
//   void startAutoStress() {
//     _autoStressEnabled = true;
//   }
//
//
//   // ------------------------------------
//   // Manual Stress Override
//   // (Button, Slider)
//   // ------------------------------------
//   void setStress(double value) {
//     state = state.copyWith(stressLevel: value);
//   }
//
//   // ------------------------------------
//   // High Contrast Toggle
//   // ------------------------------------
//   void toggleContrast(bool value) {
//     state = state.copyWith(highContrast: value);
//   }
//
//   // ------------------------------------
//   // Neurodiversity Profile Presets
//   // ------------------------------------
//   void applyProfilePreset(String profile) {
//     switch (profile) {
//       case 'ADHD':
//         state = state.copyWith(
//           profile: profile,
//           minimalMode: true,      // ADHD prefers minimal UI
//           highContrast: false,
//           stressLevel: 20,        // calm starting point
//         );
//         break;
//
//       case 'Autism':
//         state = state.copyWith(
//           profile: profile,
//           minimalMode: true,      // Autism prefers reduced clutter
//           highContrast: true,     // high visibility
//           stressLevel: 15,
//         );
//         break;
//
//       // case 'PTSD':
//       //   state = state.copyWith(
//       //     profile: profile,
//       //     minimalMode: false,
//       //     highContrast: false,
//       //     stressLevel: 10,        // start very calm
//       //   );
//       //   break;
//
//       // case 'Neurotypical':
//       // default:
//       //   state = state.copyWith(
//       //     profile: profile,
//       //     minimalMode: false,
//       //     highContrast: false,
//       //     stressLevel: 20,
//       //   );
//     }
//   }
//
//   // ------------------------------------
//   // Backwards compatibility for UI
//   // (Old setProfile still works)
//   // ------------------------------------
//   void setProfile(String profile) {
//     applyProfilePreset(profile);
//   }
//
//   // ------------------------------------
//   // Dispose cleanup
//   // ------------------------------------
//   @override
//   void onDispose() {
//     _timer?.cancel();
//   }
// }
//
// // -------------------------------------------------------
// // RIVERPOD PROVIDER
// // -------------------------------------------------------
// final driverStateProvider =
// NotifierProvider<DriverStateNotifier, DriverState>(
//   DriverStateNotifier.new,
// );
