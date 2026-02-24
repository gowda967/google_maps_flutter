import 'package:flutter/material.dart';
import 'package:google_maps_flutter_demo/features/map/custom_info_window.dart';
import 'package:google_maps_flutter_demo/features/map/map_polygon.dart';
import 'package:google_maps_flutter_demo/features/map/map_polyline.dart';
import 'package:google_maps_flutter_demo/features/map/map_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const CustomInfoWindows(),
    );
  }
}
