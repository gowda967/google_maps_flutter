import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CustomInfoWindows extends StatefulWidget {
  const CustomInfoWindows({super.key});

  @override
  State<CustomInfoWindows> createState() => _CustomInfoWindowsState();
}

class _CustomInfoWindowsState extends State<CustomInfoWindows> {
  final CustomInfoWindowController customInfoWindowController =
      CustomInfoWindowController();
  Set<Marker> marker = {};
  final List<LatLng> points = [
    const LatLng(10.8624, 78.6899),
    const LatLng(10.7750, 78.7750),
    const LatLng(10.7614, 78.7092),
    const LatLng(10.7878, 78.6124),
    const LatLng(10.8400, 78.6550),
  ];

  final List<String> locationNames = [
    'Srirangam / Kollidam River',
    'Thiruverumbur / NIT Trichy',
    'Tiruchirappalli International Airport (TRZ)',
    'Somarasampettai / Ramji Nagar',
    'Woraiyur / Cauvery River',
  ];

  final List<String> locationImages = [
    // 1. Srirangam Island & River Aerial View
    'https://commons.wikimedia.org/wiki/Special:FilePath/Aerial_photograph_of_Srirangam_Island_between_Kaveri_and_Kollidam_rivers.JPG',

    // 2. NIT Trichy Clock Tower
    'https://commons.wikimedia.org/wiki/Special:FilePath/Clock_Tower_NITT.jpg',

    // 3. Tiruchirappalli International Airport Front
    'https://commons.wikimedia.org/wiki/Special:FilePath/Tiruchirappalli_International_Airport.jpg',

    // 4. Somarasampettai / General Trichy Outer (Represented by nearby Rockfort)
    'https://commons.wikimedia.org/wiki/Special:FilePath/Tiruchirapalli_Rock_Fort.jpg',

    // 5. Cauvery River Flowing
    'https://commons.wikimedia.org/wiki/Special:FilePath/Cauvery_River.jpg',
  ];

  @override
  void initState() {
    super.initState();
    displayInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: LatLng(12.796564419737733, 78.01403420882257),
              zoom: 8,
            ),
            markers: marker,
            onMapCreated: (controller) {
              customInfoWindowController.googleMapController = controller;
            },
          ),
          CustomInfoWindow(
            controller: customInfoWindowController,
            height: 175,
            width: 300,
            offset: 40,
          ),
        ],
      ),
    );
  }

  void displayInfo() {
    for (var i = 0; i < points.length; i++) {
      marker.add(
        Marker(
          markerId: MarkerId(i.toString()),
          icon: BitmapDescriptor.defaultMarker,
          position: points[i],
          onTap: () {
            customInfoWindowController.addInfoWindow!(
              Container(
                decoration: BoxDecoration(color: Colors.white),
                child: Column(
                  children: [
                    Image.network(
                      locationImages[i],
                      height: 125,
                      width: 250,
                      fit: BoxFit.cover,
                    ),
                    SizedBox(height: 10),
                    Text(
                      locationNames[i],
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              points[i],
            );
          },
        ),
      );
    }
  }
}
