// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
//
// class RouteMap extends StatefulWidget {
//   @override
//   _RouteMapState createState() => _RouteMapState();
// }
//
// class _RouteMapState extends State<RouteMap> {
//   late GoogleMapController _mapController;
//
//
//   final List<LatLng> _routeCoordinates = [
//     LatLng(23.0225, 72.5714),
//     LatLng(23.0307, 72.5853),
//     LatLng(23.0446, 72.6692),
//     LatLng(23.0426, 72.6602),
//   ];
//
//   // polylines
//
//   Set<Polyline> _polylines = {};
//   // markers
//   Set<Marker> _markers = {};
//
//   @override
//   void initState() {
//     super.initState();
//     _createPolylines();
//     _createMarkers();
//   }
//
//   void _createPolylines() {
//     setState(() {
//       _polylines.add(
//         Polyline(
//           polylineId: PolylineId("route"),
//           points: _routeCoordinates,
//           color: Colors.blue,
//           width: 5,
//         ),
//       );
//     });
//   }
//
//   void _createMarkers() {
//     setState(() {
//
//       _markers.add(
//         Marker(
//           markerId: MarkerId("ahmedabad"),
//           position: LatLng(23.0225, 72.5714),
//           icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
//         ),
//       );
//
//
//       _markers.add(
//         Marker(
//           markerId: MarkerId("sabarmati"),
//           position: LatLng(23.0307, 72.5853),
//           icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
//         ),
//       );
//
//
//       _markers.add(
//         Marker(
//           markerId: MarkerId("nikol"),
//           position: LatLng(23.0446, 72.6692),
//           icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
//         ),
//       );
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Route Map: Ahmedabad to Nikol"),
//       ),
//       body: GoogleMap(
//         initialCameraPosition: CameraPosition(
//           target: LatLng(23.0225, 72.5714),
//           zoom: 12,
//         ),
//         polylines: _polylines, // for the route
//         markers: _markers, // locations
//         onMapCreated: (GoogleMapController controller) {
//           _mapController = controller;
//         },
//       ),
//     );
//   }
// }
//
// void main() {
//   runApp(MaterialApp(
//     home: RouteMap(),
//   ));
// }