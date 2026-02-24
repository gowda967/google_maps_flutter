import 'dart:async';
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapPolygon extends StatefulWidget {
  const MapPolygon({super.key});

  @override
  State<MapPolygon> createState() => _MapPolygonState();
}

class _MapPolygonState extends State<MapPolygon> {
  final LatLng myCurrentLocation = LatLng(
    12.796564419737733,
    78.01403420882257,
  );
  BitmapDescriptor customIcon = BitmapDescriptor.defaultMarker;
  late GoogleMapController googleMapController;
  Set<Marker> marker = {};
  final Completer<GoogleMapController> _completer = Completer();
  Set<Polygon> polygon = HashSet<Polygon>();
  List<LatLng> points = [
    const LatLng(12.8153, 77.9717), // North
    const LatLng(12.8126, 77.9782), // North-East
    const LatLng(12.8063, 77.9809), // East
    const LatLng(12.8000, 77.9782), // South-East
    const LatLng(12.7973, 77.9717), // South
    const LatLng(12.8000, 77.9652), // South-West
    const LatLng(12.8063, 77.9625), // West
    const LatLng(12.8126, 77.9652),
  ];
  @override
  void initState() {
    super.initState();
    addPolyGon();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        myLocationButtonEnabled: false,
        initialCameraPosition: CameraPosition(
          target: myCurrentLocation,
          zoom: 8,
        ),
        onMapCreated: (controller) {
          googleMapController = controller;
          _completer.complete(controller);
        },
        markers: marker,
        polygons: polygon,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        onPressed: () async {
          Position position = await currentPosition();
          googleMapController.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(
                target: LatLng(position.latitude, position.longitude),
                zoom: 10,
              ),
            ),
          );
          marker.clear();
          marker.add(
            Marker(
              markerId: MarkerId("my location"),
              position: LatLng(position.latitude, position.longitude),
            ),
          );
          setState(() {});
        },
        child: Icon(Icons.my_location, size: 30),
      ),
    );
  }

  void _custoMarker() {
    BitmapDescriptor.asset(
      ImageConfiguration(),
      'assets/images/bus-station.png',
      height: 40,
    ).then((value) {
      setState(() {
        customIcon = value;
      });
    });
  }

  Future<Position> currentPosition() async {
    bool serviceEnable;
    LocationPermission permission;

    serviceEnable = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnable) {
      Future.error("Location services are desabled");
    }
    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error("Location Permisson denied");
      }
    }
    if (permission == LocationPermission.deniedForever) {
      return Future.error("Location denied permanently");
    }

    Position position = await Geolocator.getCurrentPosition();
    return position;
  }

  void addPolyGon() {
    polygon.add(
      Polygon(
        polygonId: PolygonId("value"),
        points: points,
        strokeColor: Colors.lightBlueAccent,
        strokeWidth: 4,
        fillColor: Colors.green,
        geodesic: true,
      ),
    );
  }
}
