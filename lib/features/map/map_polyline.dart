import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapPolyline extends StatefulWidget {
  const MapPolyline({super.key});

  @override
  State<MapPolyline> createState() => _MapPolylineState();
}

class _MapPolylineState extends State<MapPolyline> {
  final LatLng myCurrentLocation = LatLng(
    12.796564419737733,
    78.01403420882257,
  );
  BitmapDescriptor customIcon = BitmapDescriptor.defaultMarker;
  late GoogleMapController googleMapController;
  Set<Marker> marker = {};
  final Set<Polyline> polyLine = {};
  List<LatLng> pointOnMap = [
    const LatLng(12.7364, 77.8326), // 1. Hosur, Tamil Nadu
    const LatLng(12.6634, 78.0124), // 2. Shoolagiri, Tamil Nadu
    const LatLng(12.8347, 77.8696), // 3. Bagalur, Tamil Nadu
    const LatLng(12.7768, 77.7688), // 4. Attibele, Karnataka
    const LatLng(12.8549, 77.7881), // 5. Sarjapur, Karnataka
    const LatLng(12.7111, 77.6955), // 6. Anekal, Karnataka
    const LatLng(12.8407, 77.6763), // 7. Electronic City (Bangalore), Karnataka
    const LatLng(12.9900, 77.9371), // 8. Malur, Karnataka
    const LatLng(12.5186, 78.2137), // 9. Krishnagiri, Tamil Nadu
    const LatLng(13.1333, 78.1333),
  ];

  @override
  void initState() {
    for (var i = 0; i < pointOnMap.length; i++) {
      marker.add(
        Marker(
          markerId: MarkerId(i.toString()),
          position: pointOnMap[i],
          infoWindow: InfoWindow(
            title: pointOnMap[i].latitude.toString(),
            snippet: "place coordinates",
          ),
          icon: BitmapDescriptor.defaultMarker,
        ),
      );
      setState(() {
        polyLine.add(
          Polyline(
            polylineId: PolylineId(i.toString()),
            points: pointOnMap,
            color: Colors.blueAccent,
          ),
        );
      });
    }
    // _custoMarker();
    super.initState();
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
        },
        markers: marker,
        polylines: polyLine,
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
