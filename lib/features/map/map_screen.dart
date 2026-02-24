import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final LatLng myCurrentLocation = LatLng(
    12.796564419737733,
    78.01403420882257,
  );
  BitmapDescriptor customIcon = BitmapDescriptor.defaultMarker;
  late GoogleMapController googleMapController;
  Set<Marker> marker = {};

  @override
  void initState() {
    _custoMarker();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        myLocationButtonEnabled: false,
        initialCameraPosition: CameraPosition(
          target: myCurrentLocation,
          zoom: 15,
        ),
        onMapCreated: (controller) {
          googleMapController = controller;
        },
        markers: marker,
        // markers: {
        //   Marker(
        //     markerId: MarkerId('Marker Id'),
        //     position: myCurrentLocation,
        //     draggable: true,
        //     onDrag: (value) {},
        //     infoWindow: InfoWindow(
        //       title: 'Title of the marker',
        //       snippet: 'more about the marker',
        //     ),
        //     icon: customIcon,
        //   ),
        // },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        onPressed: () async {
          Position position = await currentPosition();
          googleMapController.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(
                target: LatLng(position.latitude, position.longitude),
                zoom: 15,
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
}
