// import 'dart:async';
// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'profileform.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
//
//
// class NavigationPage extends StatefulWidget {
//   final UserProfile profile;
//   final String source;
//   final String destination;
//
//   const NavigationPage({
//     super.key,
//     required this.profile,
//     required this.source,
//     required this.destination,
//   });
//
//
//   @override
//   State<NavigationPage> createState() => _NavigationPageState();
// }
//
// class _NavigationPageState extends State<NavigationPage> with TickerProviderStateMixin {
//   int elapsedTime = 0;
//   int heartRate = 72;
//   int gazeFocus = 95;
//   int speed = 30;
//   double stressLevel = 0.2;
//   Timer? timer;
//   double journeyProgress = 0;
//
//   late AnimationController carController;
//   late Animation<Offset> carAnimation;
//   late AnimationController voiceController;
//
//   bool get isADHD => widget.profile.condition == Condition.adhd;
//   bool get isAutism => widget.profile.condition == Condition.autism;
//
//
//   final int simulationDuration = 60;
//
//   List<String> instructions = [
//     "Head north on Main Street",
//     "Continue for 200 meters",
//     "Turn right in 150 meters",
//     "Turn right onto Shivaji Park",
//     "Continue straight for 300 meters",
//     "Turn left in 100 meters",
//     "Turn left onto BKC",
//     "Destination ahead on right",
//     "You have arrived"
//   ];
//
//   int currentInstructionIndex = 0;
//
//   // final String localMapAssetPath = 'assets/map.png';
//
//   @override
//   void initState() {
//     super.initState();
//
//     carController = AnimationController(
//       vsync: this,
//       duration: Duration(seconds: simulationDuration),
//     );
//
//     carAnimation = Tween<Offset>(
//       begin: const Offset(0.0, 0.0),
//       end: const Offset(1.0, 1.0),
//     ).animate(carController);
//
//     voiceController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1500),
//     )..repeat(reverse: true);
//
//     carController.forward();
//
//     timer = Timer.periodic(const Duration(seconds: 1), (_) {
//       setState(() {
//         elapsedTime++;
//         journeyProgress = elapsedTime / simulationDuration;
//
//         if (elapsedTime % 7 == 0 && currentInstructionIndex < instructions.length - 1) {
//           currentInstructionIndex++;
//         }
//
//         double progress = journeyProgress;
//
//         if (progress <= 1 / 3) {
//           speed = 30 + Random().nextInt(5);
//           stressLevel = 0.3 + Random().nextDouble() * 0.1;
//           heartRate = 70 + Random().nextInt(6);
//           gazeFocus = 85 + Random().nextInt(6);
//         } else if (progress <= 2 / 3) {
//           speed = 25 + Random().nextInt(10);
//           stressLevel = 0.7 + Random().nextDouble() * 0.3;
//           heartRate = 90 + Random().nextInt(15);
//           gazeFocus = 70 + Random().nextInt(15);
//         } else {
//           speed = 20 + Random().nextInt(6);
//           stressLevel = 0.1 + Random().nextDouble() * 0.1;
//           heartRate = 65 + Random().nextInt(6);
//           gazeFocus = 90 + Random().nextInt(6);
//         }
//
//         if (elapsedTime >= simulationDuration) {
//           timer?.cancel();
//         }
//       });
//     });
//   }
//
//   @override
//   void dispose() {
//     timer?.cancel();
//     carController.dispose();
//     voiceController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final double startXOnImage = 0.16;
//     final double startYOnImage = 0.49;
//     final double endXOnImage = 0.81;
//     final double endYOnImage = 0.51;
//
//     // Soft muted blues and greens
//     final paleBlue = Colors.blue[200]!.withOpacity(0.7);
//     final softTeal = Colors.teal[300]!.withOpacity(0.7);
//     final darkBlueGrey = Colors.blueGrey[900];
//     final mediumBlueGrey = Colors.blueGrey[800];
//     final lightBlueGrey = Colors.blueGrey[700];
//
//     return Scaffold(
//       backgroundColor: darkBlueGrey,
//       body: Column(
//         children: [
//           Expanded(
//             child: Stack(
//               children: [
//                 // Google Map
//                 Container(
//                   color: mediumBlueGrey,
//                   child: GoogleMap(
//                     initialCameraPosition: const CameraPosition(
//                       target: LatLng(19.0896, 72.8656), // Mumbai
//                       zoom: 14,
//                     ),
//                     markers: {
//                       Marker(
//                         markerId: const MarkerId('car'),
//                         position: LatLng(
//                           19.0896 + journeyProgress * 0.01,
//                           72.8656 + journeyProgress * 0.01,
//                         ),
//                         icon: BitmapDescriptor.defaultMarkerWithHue(
//                           BitmapDescriptor.hueAzure,
//                         ),
//                       ),
//                     },
//                     zoomControlsEnabled: false,
//                     myLocationButtonEnabled: false,
//                     mapToolbarEnabled: false,
//                   ),
//                 ),
//
//
//                 // Car Icon
//                 Positioned(
//                   left: (MediaQuery.of(context).size.width * startXOnImage) +
//                       ((MediaQuery.of(context).size.width * endXOnImage) -
//                           (MediaQuery.of(context).size.width * startXOnImage)) *
//                           journeyProgress -
//                       15,
//                   top: (MediaQuery.of(context).size.height * startYOnImage) +
//                       ((MediaQuery.of(context).size.height * endYOnImage) -
//                           (MediaQuery.of(context).size.height * startYOnImage)) *
//                           journeyProgress -
//                       15,
//                   child: Container(
//                     padding: const EdgeInsets.all(8),
//                     decoration: BoxDecoration(
//                       color: softTeal,
//                       shape: BoxShape.circle,
//                       border: Border.all(color: lightBlueGrey!, width: 2),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.3),
//                           spreadRadius: 1,
//                           blurRadius: 3,
//                           offset: const Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                     child: const Icon(
//                       Icons.car_rental,
//                       color: Colors.blueGrey,
//                       size: 24,
//                     ),
//                   ),
//                 ),
//
//                 // Navigation Instruction
//                 Positioned(
//                   top: 50,
//                   left: 20,
//                   right: 20,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
//                     decoration: BoxDecoration(
//                       color: mediumBlueGrey!.withOpacity(0.95),
//                       borderRadius: BorderRadius.circular(16),
//                       border: Border.all(color: lightBlueGrey, width: 2),
//                     ),
//                     child: Text(
//                       instructions[currentInstructionIndex],
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         color: paleBlue,
//                         fontSize: 28,
//                         fontWeight: FontWeight.w600,
//                         height: 1.3,
//                         letterSpacing: 0.5,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // Bottom Dashboard
//           // Container(
//           //   decoration: BoxDecoration(
//           //     color: mediumBlueGrey,
//           //     border: Border(top: BorderSide(color: lightBlueGrey, width: 2)),
//           //   ),
//           //   child: Column(
//           //     children: [
//           //       // Stress Level Bar
//           //       Container(
//           //         padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
//           //         child: Column(
//           //           crossAxisAlignment: CrossAxisAlignment.start,
//           //           children: [
//           //             Row(
//           //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           //               children: [
//           //                 Text(
//           //                   'Stress Level',
//           //                   style: TextStyle(
//           //                     color: paleBlue,
//           //                     fontSize: 16,
//           //                     fontWeight: FontWeight.w600,
//           //                     letterSpacing: 0.5,
//           //                   ),
//           //                 ),
//           //                 Text(
//           //                   '${(stressLevel * 100).toInt()}%',
//           //                   style: TextStyle(
//           //                     color: softTeal,
//           //                     fontSize: 18,
//           //                     fontWeight: FontWeight.bold,
//           //                     letterSpacing: 0.5,
//           //                   ),
//           //                 ),
//           //               ],
//           //             ),
//           //             const SizedBox(height: 12),
//           //             Container(
//           //               height: 12,
//           //               decoration: BoxDecoration(
//           //                 color: darkBlueGrey,
//           //                 borderRadius: BorderRadius.circular(6),
//           //                 border: Border.all(color: lightBlueGrey, width: 1),
//           //               ),
//           //               child: ClipRRect(
//           //                 borderRadius: BorderRadius.circular(5),
//           //                 child: Stack(
//           //                   children: [
//           //                     FractionallySizedBox(
//           //                       widthFactor: stressLevel,
//           //                       child: Container(
//           //                         decoration: BoxDecoration(
//           //                           gradient: LinearGradient(
//           //                             colors: [
//           //                               paleBlue,
//           //                               softTeal,
//           //                             ],
//           //                           ),
//           //                         ),
//           //                       ),
//           //                     ),
//           //                   ],
//           //                 ),
//           //               ),
//           //             ),
//           //             const SizedBox(height: 8),
//           //             Row(
//           //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           //               children: [
//           //                 Text(
//           //                   'Calm',
//           //                   style: TextStyle(
//           //                     color: paleBlue,
//           //                     fontSize: 12,
//           //                     fontWeight: FontWeight.w500,
//           //                   ),
//           //                 ),
//           //                 Text(
//           //                   'Moderate',
//           //                   style: TextStyle(
//           //                     color: paleBlue,
//           //                     fontSize: 12,
//           //                     fontWeight: FontWeight.w500,
//           //                   ),
//           //                 ),
//           //                 Text(
//           //                   'High',
//           //                   style: TextStyle(
//           //                     color: paleBlue,
//           //                     fontSize: 12,
//           //                     fontWeight: FontWeight.w500,
//           //                   ),
//           //                 ),
//           //               ],
//           //             ),
//           //           ],
//           //         ),
//           //       ),
//           //
//           //       Divider(color: lightBlueGrey, height: 1, thickness: 1),
//           //
//           //       // Metrics Row
//           //       Padding(
//           //         padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
//           //         child: Row(
//           //           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           //           children: [
//           //             _metricItem(Icons.favorite, "$heartRate", "BPM", paleBlue),
//           //             _metricItem(Icons.remove_red_eye, "$gazeFocus", "%", paleBlue),
//           //             _metricItem(Icons.speed, "$speed", "km/h", paleBlue),
//           //           ],
//           //         ),
//           //       ),
//           //
//           //       // Voice Input Indicator
//           //       Container(
//           //         padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
//           //         child: AnimatedBuilder(
//           //           animation: voiceController,
//           //           builder: (context, child) {
//           //             return Row(
//           //               mainAxisAlignment: MainAxisAlignment.center,
//           //               crossAxisAlignment: CrossAxisAlignment.center,
//           //               children: List.generate(25, (index) {
//           //                 double phase = (index / 25) * 2 * pi;
//           //                 double amplitude = sin(voiceController.value * 2 * pi + phase).abs();
//           //                 double height = 8 + (amplitude * 32);
//           //
//           //                 return Container(
//           //                   width: 4,
//           //                   height: height,
//           //                   margin: const EdgeInsets.symmetric(horizontal: 2),
//           //                   decoration: BoxDecoration(
//           //                     color: softTeal,
//           //                     borderRadius: BorderRadius.circular(2),
//           //                   ),
//           //                 );
//           //               }),
//           //             );
//           //           },
//           //         ),
//           //       ),
//           //
//           //       // Journey Progress
//           //       Padding(
//           //         padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
//           //         child: ClipRRect(
//           //           borderRadius: BorderRadius.circular(4),
//           //           child: LinearProgressIndicator(
//           //             value: journeyProgress,
//           //             color: softTeal,
//           //             backgroundColor: darkBlueGrey,
//           //             minHeight: 8,
//           //           ),
//           //         ),
//           //       ),
//           //     ],
//           //   ),
//           // ),
//         ],
//       ),
//     );
//   }
//
//   Widget _metricItem(IconData icon, String value, String unit, Color color) {
//     return Column(
//       children: [
//         Icon(
//           icon,
//           color: color,
//           size: 28,
//         ),
//         const SizedBox(height: 8),
//         Text(
//           value,
//           style: TextStyle(
//             color: color,
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//             letterSpacing: 0.5,
//           ),
//         ),
//         const SizedBox(height: 2),
//         Text(
//           unit,
//           style: TextStyle(
//             color: color.withOpacity(0.7),
//             fontSize: 14,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }
// }


// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'profileform.dart';
//
// class NavigationPage extends StatefulWidget {
//   final UserProfile profile;
//   final String source;
//   final String destination;
//
//   const NavigationPage({
//     super.key,
//     required this.profile,
//     required this.source,
//     required this.destination,
//   });
//
//   @override
//   State<NavigationPage> createState() => _NavigationPageState();
// }
//
// class _NavigationPageState extends State<NavigationPage> {
//   Timer? timer;
//   double journeyProgress = 0.0;
//
//   final int simulationDuration = 60; // seconds
//   int elapsedTime = 0;
//
//
//   GoogleMapController? _mapController;
//   String? _mapStyle;
//
//   static const LatLng startPoint = LatLng(19.0896, 72.8656); // Mumbai
//   static const LatLng endPoint = LatLng(19.0996, 72.8756);   // Slight offset
//
//   LatLng get carPosition {
//     return LatLng(
//       startPoint.latitude +
//           (endPoint.latitude - startPoint.latitude) * journeyProgress,
//       startPoint.longitude +
//           (endPoint.longitude - startPoint.longitude) * journeyProgress,
//     );
//   }
//
//   // @override
//   // void initState() {
//   //   super.initState();
//   //
//   //
//   //
//   //   // Mock journey progress update
//   //   timer = Timer.periodic(const Duration(seconds: 1), (_) {
//   //     setState(() {
//   //       elapsedTime++;
//   //       journeyProgress = elapsedTime / simulationDuration;
//   //
//   //       if (journeyProgress >= 1) {
//   //         journeyProgress = 1;
//   //         timer?.cancel();
//   //       }
//   //     });
//   //   });
//   // }
//   @override
//   void initState() {
//     super.initState();
//
//     DefaultAssetBundle.of(context)
//         .loadString('assets/map_style_dark.json')
//         .then((style) {
//       _mapStyle = style;
//     });
//
//     timer = Timer.periodic(const Duration(seconds: 1), (_) {
//       setState(() {
//         journeyProgress += 0.02;
//         if (journeyProgress >= 1) timer?.cancel();
//       });
//     });
//   }
//
//
//   @override
//   void dispose() {
//     timer?.cancel();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: GoogleMap(
//         initialCameraPosition: const CameraPosition(
//           target: startPoint,
//           zoom: 14,
//         ),
//         markers: {
//           Marker(
//             markerId: const MarkerId('car'),
//             position: carPosition,
//             icon: BitmapDescriptor.defaultMarkerWithHue(
//               BitmapDescriptor.hueAzure,
//             ),
//           ),
//         },
//         zoomControlsEnabled: false,
//         myLocationButtonEnabled: false,
//         mapToolbarEnabled: false,
//       ),
//     );
//   }
// }


// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'profileform.dart';
//
// class NavigationPage extends StatefulWidget {
//   final UserProfile profile;
//   final String source;
//   final String destination;
//
//   const NavigationPage({
//     super.key,
//     required this.profile,
//     required this.source,
//     required this.destination,
//   });
//
//   @override
//   State<NavigationPage> createState() => _NavigationPageState();
// }
//
// class _NavigationPageState extends State<NavigationPage> {
//   Timer? timer;
//   double journeyProgress = 0.0;
//
//   GoogleMapController? _mapController;
//   String? _mapStyle;
//
//   static const LatLng startPoint = LatLng(19.0896, 72.8656);
//   static const LatLng endPoint = LatLng(19.0996, 72.8756);
//
//   LatLng get carPosition {
//     return LatLng(
//       startPoint.latitude +
//           (endPoint.latitude - startPoint.latitude) * journeyProgress,
//       startPoint.longitude +
//           (endPoint.longitude - startPoint.longitude) * journeyProgress,
//     );
//   }
//
//   @override
//   void initState() {
//     super.initState();
//
//     // Load dark map style
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       DefaultAssetBundle.of(context)
//           .loadString('assets/map_style_dark.json')
//           .then((style) {
//         _mapStyle = style;
//         if (_mapController != null) {
//           _mapController!.setMapStyle(_mapStyle);
//         }
//       });
//     });
//
//     // Mock navigation movement
//     timer = Timer.periodic(const Duration(seconds: 1), (_) {
//       setState(() {
//         journeyProgress += 0.02;
//         if (journeyProgress >= 1) {
//           journeyProgress = 1;
//           timer?.cancel();
//         }
//       });
//     });
//   }
//
//   @override
//   void dispose() {
//     timer?.cancel();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: GoogleMap(
//         initialCameraPosition: const CameraPosition(
//           target: startPoint,
//           zoom: 14,
//         ),
//
//         //  APPLY MAP STYLE HERE
//         onMapCreated: (controller) {
//           _mapController = controller;
//           if (_mapStyle != null) {
//             _mapController!.setMapStyle(_mapStyle);
//           }
//         },
//
//         //  CYAN CAR MARKER
//         markers: {
//           Marker(
//             markerId: const MarkerId('car'),
//             position: carPosition,
//             icon: BitmapDescriptor.defaultMarkerWithHue(
//               BitmapDescriptor.hueCyan,
//             ),
//           ),
//         },
//
//         zoomControlsEnabled: false,
//         myLocationButtonEnabled: false,
//         mapToolbarEnabled: false,
//       ),
//     );
//   }
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'profileform.dart';

class NavigationPage extends StatefulWidget {
  final UserProfile profile;
  final String source;
  final String destination;

  const NavigationPage({
    super.key,
    required this.profile,
    required this.source,
    required this.destination,
  });

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  GoogleMapController? _mapController;
  Timer? timer;

  double journeyProgress = 0.0;

  static const LatLng startPoint = LatLng(19.0896, 72.8656);
  static const LatLng endPoint = LatLng(19.0996, 72.8756);

  /// ---- MOVE CAR BETWEEN TWO POINTS ----
  LatLng get carPosition {
    return LatLng(
      startPoint.latitude +
          (endPoint.latitude - startPoint.latitude) * journeyProgress,
      startPoint.longitude +
          (endPoint.longitude - startPoint.longitude) * journeyProgress,
    );
  }

  /// ---- MARKER COLOR BASED ON PROFILE ----
  BitmapDescriptor get carMarker {
    if (widget.profile.condition == Condition.adhd) {
      return BitmapDescriptor.defaultMarkerWithHue(
        BitmapDescriptor.hueCyan, // HIGH VISIBILITY on dark map
      );
    } else {
      return BitmapDescriptor.defaultMarkerWithHue(
        BitmapDescriptor.hueBlue, // HIGH CONTRAST on light map
      );
    }
  }

  /// ---- APPLY MAP STYLE BASED ON PROFILE ----
  Future<void> _applyMapStyle() async {
    final stylePath =
    widget.profile.condition == Condition.adhd
        ? 'assets/map_style_dark.json'
        : 'assets/map_style_calm.json';

    final style = await DefaultAssetBundle.of(context).loadString(stylePath);
    _mapController?.setMapStyle(style);
  }

  @override
  void initState() {
    super.initState();

    // Simulated navigation movement
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        journeyProgress += 0.02;
        if (journeyProgress >= 1) {
          journeyProgress = 1;
          timer?.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: startPoint,
          zoom: 14,
        ),

        onMapCreated: (controller) {
          _mapController = controller;
          _applyMapStyle(); // 🔥 APPLY FULL MAP COLOR
        },

        markers: {
          Marker(
            markerId: const MarkerId('car'),
            position: carPosition,
            icon: carMarker,
          ),
        },

        zoomControlsEnabled: false,
        myLocationButtonEnabled: false,
        mapToolbarEnabled: false,
      ),
    );
  }
}


