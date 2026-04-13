import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';

import '../common/app_colors.dart';
import '../controller/google_maps_controller.dart';
import '../ui/dashboard/dashbaord_screen.dart';
import 'dart:ui' as ui;

import 'employee_list_screen.dart';

class RouteMap extends StatefulWidget {
  String? EmployeeID;

  RouteMap({super.key, this.EmployeeID});

  @override
  _RouteMapState createState() => _RouteMapState();
}

class _RouteMapState extends State<RouteMap> {
  late GoogleMapController _mapController;
  GoogleMapsController _googleMapsController = Get.put(GoogleMapsController());

  Set<Polyline> _polylines = {};
  Set<Marker> _markers = {};
  List<List<Map<String, String>>> routejson = [];

  LatLng _initialPosition = LatLng(23.0225, 72.5714);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _googleMapsController.currentLocationCall(widget.EmployeeID ?? "");
    });
  }

  Future<BitmapDescriptor> _createCustomMarker(String text) async {
    final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(pictureRecorder);
    final Paint paint = Paint()..color = Colors.red;
    final double size = 60.0;

    // Draw a circle
    canvas.drawCircle(Offset(size / 2, size / 2), size / 2, paint);

    // Add number text
    final TextPainter textPainter = TextPainter(
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );
    textPainter.text = TextSpan(
      text: text,
      style: TextStyle(
          fontSize: 40, color: Colors.white, fontWeight: FontWeight.bold),
    );

    textPainter.layout();
    textPainter.paint(
        canvas,
        Offset(
            (size - textPainter.width) / 2, (size - textPainter.height) / 2));

    final img = await pictureRecorder
        .endRecording()
        .toImage(size.toInt(), size.toInt());
    final data = await img.toByteData(format: ui.ImageByteFormat.png);

    return BitmapDescriptor.fromBytes(data!.buffer.asUint8List());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    ever(_googleMapsController.googleMapsModel, (_) {
      if (_googleMapsController.googleMapsModel.value != null) {
        _updateRouteData();
      }
    });
  }

  // void _updateRouteData() {
  //   routejson.clear();
  //   var apiData = _googleMapsController.googleMapsModel.value?.data;
  //
  //   if (apiData != null && apiData.isNotEmpty) {
  //     bool firstLocationSet = false;
  //     List<Map<String, String>> sequentialRoute = [];
  //
  //     for (int i = 0; i < apiData.length; i++) {
  //       var data = apiData[i];
  //
  //       if (data.startLocations != null && data.startLocations!.isNotEmpty) {
  //         var start = data.startLocations!.first;
  //         double lat = double.parse(start.lat!);
  //         double lng = double.parse(start.lng!);
  //
  //         if (!firstLocationSet) {
  //           _initialPosition =
  //               LatLng(lat, lng); // Set first visit location as initial
  //           firstLocationSet = true;
  //         }
  //
  //         sequentialRoute.add({
  //           "Lat": start.lat!,
  //           "Lng": start.lng!,
  //           "time": "Start: ${start.startTime}"
  //         });
  //       }
  //
  //       if (data.endLocations != null && data.endLocations!.isNotEmpty) {
  //         var end = data.endLocations!.first;
  //         sequentialRoute.add({
  //           "Lat": end.endLat!,
  //           "Lng": end.endLng!,
  //           "time": "End: ${end.endTime}"
  //         });
  //       }
  //     }
  //
  //     if (sequentialRoute.isNotEmpty) {
  //       routejson.add(sequentialRoute);
  //     }
  //   }
  //
  //   _createPolylines();
  //   _createMarkers();
  //   setState(() {});
  // }
  void _updateRouteData() {
    routejson.clear();
    var apiData = _googleMapsController.googleMapsModel.value?.data;

    if (apiData != null && apiData.isNotEmpty) {
      bool firstLocationSet = false;
      List<Map<String, String>> sequentialRoute = [];

      for (int i = 0; i < apiData.length; i++) {
        var data = apiData[i];

        // Handle start location
        if (data.lat != null && data.long != null) {
          double lat = double.parse(data.lat!);
          double lng = double.parse(data.long!);

          if (!firstLocationSet) {
            _initialPosition = LatLng(lat, lng);
            firstLocationSet = true;
          }

          sequentialRoute.add({
            "Lat": data.lat!,
            "Lng": data.long!,
            "time": "Start: ${data.startTime ?? ''}"
          });
        }

        // Handle end location
        if (data.endLat != null && data.endLong != null) {
          sequentialRoute.add({
            "Lat": data.endLat!,
            "Lng": data.endLong!,
            "time": "End: ${data.endTime ?? ''}"
          });
        }
      }

      if (sequentialRoute.isNotEmpty) {
        routejson.add(sequentialRoute);
      }
    }

    _createPolylines();
    _createMarkers();
    setState(() {});
  }

  void _createPolylines() {
    _polylines.clear();
    List<LatLng> allCoordinates = [];

    for (var route in routejson) {
      for (var point in route) {
        double lat = double.parse(point["Lat"]!);
        double lng = double.parse(point["Lng"]!);
        allCoordinates.add(LatLng(lat, lng));
      }
    }

    setState(() {
      _polylines.add(
        Polyline(
          polylineId: PolylineId("all_routes"),
          points: allCoordinates,
          color: AppColors.appColor,
          width: 5,
        ),
      );
    });
  }

  // void _createMarkers() async {
  //   _markers.clear();
  //
  //   for (var i = 0;
  //   i < _googleMapsController.googleMapsModel.value!.data!.length;
  //   i++) {
  //     var visit = _googleMapsController.googleMapsModel.value!.data![i];
  //
  //     if (visit.startLocations != null &&
  //         visit.startLocations!.isNotEmpty &&
  //         visit.endLocations != null &&
  //         visit.endLocations!.isNotEmpty) {
  //       var start = visit.startLocations!.first;
  //       var end = visit.endLocations!.first;
  //
  //       double lat = double.parse(end.endLat!);
  //       double lng = double.parse(end.endLng!);
  //       String startTime = "Start Time: ${start.startTime}";
  //       String endTime = "End Time: ${end.endTime}";
  //
  //       BitmapDescriptor customIcon =
  //       await _createCustomMarker((i + 1).toString());
  //
  //       _markers.add(
  //         Marker(
  //           markerId: MarkerId("visit_$i"),
  //           position: LatLng(lat, lng),
  //           icon: customIcon,
  //           onTap: () {
  //             _getAddressFromLatLng(lat, lng, startTime, endTime);
  //           },
  //         ),
  //       );
  //     }
  //   }
  //
  //   setState(() {});
  // }
  void _createMarkers() async {
    _markers.clear();

    var apiData = _googleMapsController.googleMapsModel.value?.data;

    if (apiData == null || apiData.isEmpty) return;

    for (var i = 0; i < apiData.length; i++) {
      var visit = apiData[i];

      if (visit.endLat != null && visit.endLong != null) {
        double lat = double.parse(visit.endLat!);
        double lng = double.parse(visit.endLong!);
        String startTime = "Start Time: ${visit.startTime ?? ''}";
        String endTime = "End Time: ${visit.endTime ?? ''}";

        BitmapDescriptor customIcon =
        await _createCustomMarker((i + 1).toString());

        _markers.add(
          Marker(
            markerId: MarkerId("visit_$i"),
            position: LatLng(lat, lng),
            icon: customIcon,
            onTap: () {
              _getAddressFromLatLng(lat, lng, startTime, endTime);
            },
          ),
        );
      }
    }

    setState(() {});
  }
  // void _createMarkers() {
  //   _markers.clear();
  //
  //   for (var i = 0;
  //       i < _googleMapsController.googleMapsModel.value!.data!.length;
  //       i++) {
  //     var visit = _googleMapsController.googleMapsModel.value!.data![i];
  //
  //     if (visit.startLocations != null &&
  //         visit.startLocations!.isNotEmpty &&
  //         visit.endLocations != null &&
  //         visit.endLocations!.isNotEmpty) {
  //       var start = visit.startLocations!.first;
  //       var end = visit.endLocations!.first;
  //
  //       double lat = double.parse(end.endLat!);
  //       double lng = double.parse(end.endLng!);
  //       String startTime = "Start Time: ${start.startTime}";
  //       String endTime = "End Time: ${end.endTime}";
  //
  //       _markers.add(
  //         Marker(
  //           markerId: MarkerId("visit_$i"),
  //           position: LatLng(lat, lng),
  //           icon:
  //               BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
  //           onTap: () {
  //             _getAddressFromLatLng(lat, lng, startTime, endTime);
  //           },
  //         ),
  //       );
  //     }
  //   }
  //
  //   setState(() {});
  // }

  Future<void> _getAddressFromLatLng(
      double lat, double lng, String startTime, String endTime) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];

        String address =
            "${place.name}, ${place.locality}, ${place.administrativeArea}, ${place.country}";

        _showPlaceInfoDialog(address, startTime, endTime);
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  void _showPlaceInfoDialog(String address, String startTime, String endTime) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Place Information"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("$address"),
              SizedBox(height: 10),
              Text(startTime),
              Text(endTime),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (_googleMapsController.isLoading.value) {
        return Center(child: CircularProgressIndicator());
      }

      return WillPopScope(
        onWillPop: () async {
          if (GetStorage().read("UserType") == "2") {
            Get.offAll(SelectEmployee());
          } else {
            Get.offAll(DashBoardScreen());
          }

          return false;
        },
        child: Scaffold(
          appBar: AppBar(
            title: Text("Route Map"),
            leading: IconButton(
                onPressed: () {
                  Get.to(DashBoardScreen());
                }, icon: Icon(CupertinoIcons.back)),
          ),
          body: GoogleMap(
            initialCameraPosition: CameraPosition(
              target: _initialPosition,
              zoom: 20,
            ),
            polylines: _polylines,
            markers: _markers,
            onMapCreated: (GoogleMapController controller) {
              _mapController = controller;
            },
          ),
        ),
      );
    });
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:geocoding/geocoding.dart';
// import 'dart:math' as math;
// import 'dart:ui' as ui;
//
// import '../common/app_colors.dart';
// import '../controller/google_maps_controller.dart';
// import '../ui/dashboard/dashbaord_screen.dart';
// import 'employee_list_screen.dart';
//
// class RouteMap extends StatefulWidget {
//   final String? EmployeeID;
//
//   const RouteMap({super.key, this.EmployeeID});
//
//   @override
//   _RouteMapState createState() => _RouteMapState();
// }
//
// class _RouteMapState extends State<RouteMap> {
//   GoogleMapController? _mapController;
//   final GoogleMapsController _googleMapsController = Get.put(GoogleMapsController());
//   bool _isMapCreated = false;
//
//   final Set<Polyline> _polylines = {};
//   final Set<Marker> _markers = {};
//   final List<List<Map<String, String>>> routejson = [];
//
//   LatLng _initialPosition = const LatLng(23.0225, 72.5714);
//   double _zoomLevel = 20.0;
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       print("Calling currentLocationCall with EmployeeID: ${widget.EmployeeID}");
//       _googleMapsController.currentLocationCall(widget.EmployeeID ?? "");
//     });
//   }
//
//   Future<BitmapDescriptor> _createCustomMarker(String text, {Color color = Colors.red}) async {
//     try {
//       final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
//       final Canvas canvas = Canvas(pictureRecorder);
//       final Paint paint = Paint()..color = color;
//       const double size = 60.0;
//
//       canvas.drawCircle(const Offset(size / 2, size / 2), size / 2, paint);
//
//       final TextPainter textPainter = TextPainter(
//         textDirection: TextDirection.ltr,
//         textAlign: TextAlign.center,
//       );
//       textPainter.text = TextSpan(
//         text: text,
//         style: const TextStyle(
//           fontSize: 40,
//           color: Colors.white,
//           fontWeight: FontWeight.bold,
//         ),
//       );
//
//       textPainter.layout();
//       textPainter.paint(
//         canvas,
//         Offset(
//           (size - textPainter.width) / 2,
//           (size - textPainter.height) / 2,
//         ),
//       );
//
//       final img = await pictureRecorder.endRecording().toImage(size.toInt(), size.toInt());
//       final data = await img.toByteData(format: ui.ImageByteFormat.png);
//       return BitmapDescriptor.fromBytes(data!.buffer.asUint8List());
//     } catch (e) {
//       print("Error creating custom marker: $e");
//       return BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed);
//     }
//   }
//
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     ever(_googleMapsController.googleMapsModel, (_) {
//       if (_googleMapsController.googleMapsModel.value != null) {
//         print("GoogleMapsModel updated, calling _updateRouteData");
//         _updateRouteData();
//       }
//     });
//   }
//
//   void _updateRouteData() {
//     try {
//       routejson.clear();
//       final apiData = _googleMapsController.googleMapsModel.value?.data;
//       print("API data: $apiData");
//
//       if (apiData != null && apiData.isNotEmpty) {
//         bool firstLocationSet = false;
//         List<Map<String, String>> sequentialRoute = [];
//
//         for (int i = 0; i < apiData.length; i++) {
//           final data = apiData[i];
//
//           if (data.startLocations != null && data.startLocations!.isNotEmpty) {
//             final start = data.startLocations!.first;
//             double lat = double.parse(start.lat!);
//             double lng = double.parse(start.lng!);
//
//             if (!firstLocationSet) {
//               _initialPosition = LatLng(lat, lng);
//               firstLocationSet = true;
//             }
//
//             sequentialRoute.add({
//               "Lat": start.lat!,
//               "Lng": start.lng!,
//               "time": "Start: ${start.startTime}",
//               "visitId": start.visitid.toString(),
//             });
//           }
//
//           if (data.endLocations != null && data.endLocations!.isNotEmpty) {
//             final end = data.endLocations!.first;
//             sequentialRoute.add({
//               "Lat": end.endLat!,
//               "Lng": end.endLng!,
//               "time": "End: ${end.endTime}",
//               "visitId": end.visitid.toString(),
//             });
//           }
//         }
//
//         if (sequentialRoute.isNotEmpty) {
//           routejson.add(sequentialRoute);
//         }
//       } else {
//         Get.snackbar(
//           'Error',
//           'No route data available.',
//           colorText: AppColors.white,
//           backgroundColor: Colors.red,
//         );
//       }
//
//       print("Route JSON: $routejson");
//       _createPolylines();
//       _createMarkers();
//       setState(() {});
//     } catch (e) {
//       print("Error in _updateRouteData: $e");
//       Get.snackbar(
//         'Error',
//         'Failed to process route data: $e',
//         colorText: AppColors.white,
//         backgroundColor: Colors.red,
//       );
//     }
//   }
//
//   void _createPolylines() {
//     try {
//       _polylines.clear();
//       print("Creating polylines, routejson: $routejson");
//
//       for (var i = 0; i < routejson.length; i++) {
//         final route = routejson[i];
//         final List<LatLng> visitCoordinates = [];
//
//         for (var point in route) {
//           try {
//             final double lat = double.parse(point["Lat"]!);
//             final double lng = double.parse(point["Lng"]!);
//             visitCoordinates.add(LatLng(lat, lng));
//             print("Added coordinate to visit $i: ($lat, $lng)");
//           } catch (e) {
//             print("Error parsing coordinate for visit $i: $e");
//             continue;
//           }
//         }
//
//         if (visitCoordinates.length >= 2) {
//           final double distance = _calculateDistance(
//             visitCoordinates[0].latitude,
//             visitCoordinates[0].longitude,
//             visitCoordinates[1].latitude,
//             visitCoordinates[1].longitude,
//           );
//           print("Visit $i distance: ${distance * 1000} meters");
//
//           if (distance < 0.01) {
//             _zoomLevel = 22.0; // Increased zoom for very close points
//             Get.snackbar(
//               'Info',
//               'Start and end points for visit $i are very close, zooming in to 22.',
//               colorText: AppColors.white,
//               backgroundColor: Colors.blue,
//             );
//           } else {
//             _zoomLevel = 20.0;
//           }
//
//           _polylines.add(
//             Polyline(
//               polylineId: PolylineId("visit_route_$i"),
//               points: visitCoordinates,
//               color: AppColors.appColor ?? Colors.green, // Bright tracking color
//               width: 20, // Increased width for visibility
//               patterns: [PatternItem.dash(10.0, )], // Dashed pattern for tracking
//               zIndex: 1,
//             ),
//           );
//           print("Polyline added for visit $i: $visitCoordinates");
//         }
//       }
//
//       print("Polylines created: ${_polylines.length}");
//       setState(() {});
//     } catch (e) {
//       print("Error in _createPolylines: $e");
//       Get.snackbar(
//         'Error',
//         'Failed to create route: $e',
//         colorText: AppColors.white,
//         backgroundColor: Colors.red,
//       );
//     }
//   }
//
//   void _createMarkers() async {
//     try {
//       _markers.clear();
//       print("Creating markers");
//
//       for (var i = 0; i < _googleMapsController.googleMapsModel.value!.data!.length; i++) {
//         final visit = _googleMapsController.googleMapsModel.value!.data![i];
//
//         if (visit.startLocations != null && visit.startLocations!.isNotEmpty) {
//           final start = visit.startLocations!.first;
//           final double lat = double.parse(start.lat!);
//           final double lng = double.parse(start.lng!);
//           final String startTime = "Start Time: ${start.startTime}";
//           final String endTime = visit.endLocations != null && visit.endLocations!.isNotEmpty
//               ? "End Time: ${visit.endLocations!.first.endTime}"
//               : "End Time: Not available";
//
//           final BitmapDescriptor startIcon = await _createCustomMarker("${i + 1}S", color: Colors.red);
//
//           double offsetLat = lat;
//           double offsetLng = lng;
//           if (visit.endLocations != null && visit.endLocations!.isNotEmpty) {
//             final end = visit.endLocations!.first;
//             final double endLat = double.parse(end.endLat!);
//             final double endLng = double.parse(end.endLng!);
//             if (_calculateDistance(lat, lng, endLat, endLng) < 0.01) {
//               offsetLat += 0.00005; // ~5 meters offset
//               offsetLng += 0.00003; // ~3 meters offset
//             }
//           }
//
//           _markers.add(
//             Marker(
//               markerId: MarkerId("start_$i"),
//               position: LatLng(offsetLat, offsetLng),
//               icon: startIcon,
//               infoWindow: InfoWindow(
//                 title: "Start",
//                 snippet: startTime,
//               ),
//               onTap: () => _getAddressFromLatLng(lat, lng, startTime, endTime),
//             ),
//           );
//           print("Start marker added for visit $i: ($offsetLat, $offsetLng)");
//         }
//
//         if (visit.endLocations != null && visit.endLocations!.isNotEmpty) {
//           final end = visit.endLocations!.first;
//           final double lat = double.parse(end.endLat!);
//           final double lng = double.parse(end.endLng!);
//           final String startTime = visit.startLocations != null && visit.startLocations!.isNotEmpty
//               ? "Start Time: ${visit.startLocations!.first.startTime}"
//               : "Start Time: Not available";
//           final String endTime = "End Time: ${end.endTime}";
//
//           final BitmapDescriptor endIcon = await _createCustomMarker("${i + 1}E", color: Colors.blue);
//
//           _markers.add(
//             Marker(
//               markerId: MarkerId("end_$i"),
//               position: LatLng(lat, lng),
//               icon: endIcon, // Corrected to endIcon
//               infoWindow: InfoWindow(
//                 title: "End",
//                 snippet: endTime,
//               ),
//               onTap: () => _getAddressFromLatLng(lat, lng, startTime, endTime),
//             ),
//           );
//           print("End marker added for visit $i: ($lat, $lng)");
//         }
//       }
//
//       print("Markers created: ${_markers.length}");
//       setState(() {
//         if (_markers.isNotEmpty && _isMapCreated) {
//           Future.delayed(const Duration(milliseconds: 500), _fitBounds);
//         }
//       });
//     } catch (e) {
//       print("Error in _createMarkers: $e");
//       Get.snackbar(
//         'Error',
//         'Failed to create markers: $e',
//         colorText: AppColors.white,
//         backgroundColor: Colors.red,
//       );
//     }
//   }
//
//   double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
//     const double R = 6371; // Earth's radius in kilometers
//     final double dLat = _degreesToRadians(lat2 - lat1);
//     final double dLon = _degreesToRadians(lon2 - lon1);
//     final double a = math.sin(dLat / 2) * math.sin(dLat / 2) +
//         math.cos(_degreesToRadians(lat1)) *
//             math.cos(_degreesToRadians(lat2)) *
//             math.sin(dLon / 2) *
//             math.sin(dLon / 2);
//     final double c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
//     return R * c; // Distance in kilometers
//   }
//
//   double _degreesToRadians(double degrees) {
//     return degrees * math.pi / 180;
//   }
//
//   void _fitBounds() {
//     if (!_isMapCreated || _markers.isEmpty || _mapController == null) {
//       print("Fit bounds skipped: map not created or no markers");
//       return;
//     }
//
//     double minLat = _markers.first.position.latitude;
//     double maxLat = _markers.first.position.latitude;
//     double minLng = _markers.first.position.longitude;
//     double maxLng = _markers.first.position.longitude;
//
//     for (var marker in _markers) {
//       minLat = math.min(minLat, marker.position.latitude);
//       maxLat = math.max(maxLat, marker.position.latitude);
//       minLng = math.min(minLng, marker.position.longitude);
//       maxLng = math.max(maxLng, marker.position.longitude);
//     }
//
//     final double latPadding = (maxLat - minLat) < 0.0001 ? 0.0005 : (maxLat - minLat) * 0.5;
//     final double lngPadding = (maxLng - minLng) < 0.0001 ? 0.0005 : (maxLng - minLng) * 0.5;
//
//     final LatLngBounds bounds = LatLngBounds(
//       southwest: LatLng(minLat - latPadding, minLng - lngPadding),
//       northeast: LatLng(maxLat + latPadding, maxLng + lngPadding),
//     );
//
//     _mapController!.animateCamera(
//       CameraUpdate.newLatLngBounds(bounds, 100), // Increased padding
//     );
//     print("Camera fitted to bounds: $bounds, zoom: $_zoomLevel");
//   }
//
//   Future<void> _getAddressFromLatLng(
//       double lat, double lng, String startTime, String endTime) async {
//     try {
//       final List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
//       if (placemarks.isNotEmpty) {
//         final Placemark place = placemarks[0];
//         final String address =
//             "${place.name ?? ''}, ${place.locality ?? ''}, ${place.administrativeArea ?? ''}, ${place.country ?? ''}";
//         print("Address for ($lat, $lng): $address");
//         _showPlaceInfoDialog(address, startTime, endTime);
//       } else {
//         print("No placemarks found for ($lat, $lng)");
//         Get.snackbar(
//           'Info',
//           'No address found for this location.',
//           colorText: AppColors.white,
//           backgroundColor: Colors.blue,
//         );
//       }
//     } catch (e) {
//       print("Error getting address: $e");
//       Get.snackbar(
//         'Error',
//         'Failed to fetch address: $e',
//         colorText: AppColors.white,
//         backgroundColor: Colors.red,
//       );
//     }
//   }
//
//   void _showPlaceInfoDialog(String address, String startTime, String endTime) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text("Place Information"),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(address),
//               const SizedBox(height: 10),
//               Text(startTime),
//               Text(endTime),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text("OK"),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       if (_googleMapsController.isLoading.value) {
//         return const Center(child: CircularProgressIndicator());
//       }
//
//       return WillPopScope(
//         onWillPop: () async {
//           if (GetStorage().read("UserType") == "2") {
//             Get.offAll( SelectEmployee());
//           } else {
//             Get.offAll( DashBoardScreen());
//           }
//           return false;
//         },
//         child: Scaffold(
//           appBar: AppBar(
//             title: const Text("Route Map"),
//           ),
//           body: GoogleMap(
//             initialCameraPosition: CameraPosition(
//               target: _initialPosition,
//               zoom: _zoomLevel,
//             ),
//             polylines: _polylines,
//             markers: _markers,
//             onMapCreated: (GoogleMapController controller) {
//               _mapController = controller;
//               _isMapCreated = true;
//               print("Map created with initial position: $_initialPosition, zoom: $_zoomLevel");
//               if (_markers.isNotEmpty) {
//                 Future.delayed(const Duration(milliseconds: 500), _fitBounds);
//               }
//               setState(() {}); // Force UI refresh
//             },
//           ),
//         ),
//       );
//     });
//   }
// }