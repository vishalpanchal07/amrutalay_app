
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';
import 'dart:ui' as ui;

import '../../common/app_colors.dart';
import '../../controller/customer_controller.dart';
import '../dashboard/dashbaord_screen.dart';
import 'customer_list_screen.dart';

class CustomerMap extends StatefulWidget {
  String? UserID;

  CustomerMap({super.key, this.UserID});

  @override
  State<CustomerMap> createState() => _CustomerMapState();
}

class _CustomerMapState extends State<CustomerMap> {
  late GoogleMapController _mapController;
  CustomerController _googleMapsController = Get.put(CustomerController());

  Set<Polyline> _polylines = {};
  Set<Marker> _markers = {};
  List<List<Map<String, String>>> routejson = [];

  LatLng _initialPosition = LatLng(23.0225, 72.5714);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      print("Initializing CustomerMap with UserID: ${widget.UserID}");
      _googleMapsController.customerCurrentLocationCall(widget.UserID ?? "");
    });
  }

  Future<BitmapDescriptor> _createCustomMarker(String text) async {
    final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(pictureRecorder);
    final Paint paint = Paint()..color = Colors.red;
    final double size = 60.0;

    canvas.drawCircle(Offset(size / 2, size / 2), size / 2, paint);

    final TextPainter textPainter = TextPainter(
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    );
    textPainter.text = TextSpan(
      text: text,
      style: TextStyle(
          fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
    );

    textPainter.layout();
    textPainter.paint(
        canvas,
        Offset((size - textPainter.width) / 2, (size - textPainter.height) / 2));

    final img = await pictureRecorder
        .endRecording()
        .toImage(size.toInt(), size.toInt());
    final data = await img.toByteData(format: ui.ImageByteFormat.png);

    return BitmapDescriptor.fromBytes(data!.buffer.asUint8List());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    ever(_googleMapsController.customerGoogleMapsModel, (_) {
      if (_googleMapsController.customerGoogleMapsModel.value != null) {
        print("CustomerGoogleMapsModel updated: ${_googleMapsController.customerGoogleMapsModel.value?.toJson()}");
        _updateRouteData();
      }
    });
  }

  // void _updateRouteData() {
  //   routejson.clear();
  //   var apiData = _googleMapsController.customerGoogleMapsModel.value?.data;
  //
  //   print("Updating route data: apiData = $apiData");
  //
  //   if (apiData != null && apiData.isNotEmpty) {
  //     bool firstLocationSet = false;
  //     List<Map<String, String>> sequentialRoute = [];
  //
  //     for (int i = 0; i < apiData.length; i++) {
  //       var data = apiData[i];
  //
  //       if (data.customerLocations != null && data.customerLocations!.isNotEmpty) {
  //         var location = data.customerLocations!.first;
  //         double lat = double.tryParse(location.lat ?? "") ?? _initialPosition.latitude;
  //         double lng = double.tryParse(location.lng ?? "") ?? _initialPosition.longitude;
  //
  //         print("Processing location $i: Lat=$lat, Lng=$lng, InTime=${location.inTime}");
  //
  //         if (!firstLocationSet) {
  //           _initialPosition = LatLng(lat, lng);
  //           firstLocationSet = true;
  //           // Update camera position
  //           _mapController.animateCamera(
  //             CameraUpdate.newCameraPosition(
  //               CameraPosition(target: _initialPosition, zoom: 60),
  //             ),
  //           );
  //         }
  //
  //         sequentialRoute.add({
  //           "Lat": location.lat ?? "",
  //           "Lng": location.lng ?? "",
  //           "time": "In Time: ${location.inTime?.isNotEmpty == true ? location.inTime : 'N/A'}",
  //         });
  //       }
  //     }
  //
  //     if (sequentialRoute.isNotEmpty) {
  //       routejson.add(sequentialRoute);
  //     }
  //   } else {
  //     print("No location data available for UserID: ${widget.UserID}");
  //   }
  //
  //   _createPolylines();
  //   _createMarkers();
  //   setState(() {});
  // }
  void _updateRouteData() {
    routejson.clear();
    var apiData = _googleMapsController.customerGoogleMapsModel.value?.data;

    print("Updating route data: apiData = $apiData");

    if (apiData != null && apiData.isNotEmpty) {
      bool firstLocationSet = false;
      List<Map<String, String>> sequentialRoute = [];

      for (int i = 0; i < apiData.length; i++) {
        var data = apiData[i];

        // ✅ use lat/long directly from your model
        double lat = double.tryParse(data.lat?.toString() ?? "") ?? _initialPosition.latitude;
        double lng = double.tryParse(data.long?.toString() ?? "") ?? _initialPosition.longitude;
        String inTime = data.inTime?.toString() ?? "N/A";

        print("Processing location $i: Lat=$lat, Lng=$lng, InTime=$inTime");

        if (!firstLocationSet) {
          _initialPosition = LatLng(lat, lng);
          firstLocationSet = true;
          _mapController.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(target: _initialPosition, zoom: 60),
            ),
          );
        }

        sequentialRoute.add({
          "Lat": lat.toString(),
          "Lng": lng.toString(),
          "time": "In Time: ${inTime.isNotEmpty ? inTime : 'N/A'}",
        });
      }

      if (sequentialRoute.isNotEmpty) {
        routejson.add(sequentialRoute);
      }
    } else {
      print("No location data available for UserID: ${widget.UserID}");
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
        double lat = double.tryParse(point["Lat"] ?? "") ?? _initialPosition.latitude;
        double lng = double.tryParse(point["Lng"] ?? "") ?? _initialPosition.longitude;
        allCoordinates.add(LatLng(lat, lng));
      }
    }

    print("Creating polylines with coordinates: $allCoordinates");

    setState(() {
      if (allCoordinates.isNotEmpty) {
        _polylines.add(
          Polyline(
            polylineId: PolylineId("all_routes"),
            points: allCoordinates,
            color: AppColors.appColor,
            width: 5,
          ),
        );
      }
    });
  }

  // void _createMarkers() async {
  //   _markers.clear();
  //
  //   var apiData = _googleMapsController.customerGoogleMapsModel.value?.data;
  //   if (apiData != null && apiData.isNotEmpty) {
  //     for (var i = 0; i < apiData.length; i++) {
  //       var data = apiData[i];
  //
  //       if (data.customerLocations != null && data.customerLocations!.isNotEmpty) {
  //         var location = data.customerLocations!.first;
  //         double lat = double.tryParse(location.lat ?? "") ?? _initialPosition.latitude;
  //         double lng = double.tryParse(location.lng ?? "") ?? _initialPosition.longitude;
  //         String inTime = "In Time: ${location.inTime?.isNotEmpty == true ? location.inTime : 'N/A'}";
  //
  //         print("Creating marker $i: Lat=$lat, Lng=$lng, InTime=$inTime");
  //
  //         // BitmapDescriptor customIcon = await _createCustomMarker((i + 1).toString());
  //
  //         _markers.add(
  //           Marker(
  //             markerId: MarkerId("location"),
  //             position: LatLng(lat, lng),
  //             // icon: customIcon,
  //             infoWindow: InfoWindow(
  //               title: "Location",
  //               snippet: "Lat: $lat, Lng: $lng",
  //             ),
  //             onTap: () {
  //               _getAddressFromLatLng(lat, lng, inTime);
  //             },
  //           ),
  //         );
  //       }
  //     }
  //   } else {
  //     print("No markers created: apiData is null or empty");
  //   }
  //
  //   setState(() {});
  // }
  void _createMarkers() async {
    _markers.clear();

    var apiData = _googleMapsController.customerGoogleMapsModel.value?.data;
    if (apiData != null && apiData.isNotEmpty) {
      for (var i = 0; i < apiData.length; i++) {
        var data = apiData[i];

        double lat = double.tryParse(data.lat?.toString() ?? "") ?? _initialPosition.latitude;
        double lng = double.tryParse(data.long?.toString() ?? "") ?? _initialPosition.longitude;
        String inTime = "In Time: ${data.inTime?.toString().isNotEmpty == true ? data.inTime : 'N/A'}";

        print("Creating marker $i: Lat=$lat, Lng=$lng, InTime=$inTime");

        _markers.add(
          Marker(
            markerId: MarkerId("location_$i"),
            position: LatLng(lat, lng),
            infoWindow: InfoWindow(
              title: "Location",
              snippet: "Lat: $lat, Lng: $lng",
            ),
            onTap: () {
              _getAddressFromLatLng(lat, lng, inTime);
            },
          ),
        );
      }
    } else {
      print("No markers created: apiData is null or empty");
    }

    setState(() {});
  }

  Future<void> _getAddressFromLatLng(double lat, double lng, String inTime) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];

        String address =
            "${place.name ?? ''}, ${place.locality ?? ''}, ${place.administrativeArea ?? ''}, ${place.country ?? ''}";

        print("Resolved address: $address");

        _showPlaceInfoDialog(address, inTime, lat, lng);
      } else {
        print("No placemarks found for Lat: $lat, Lng: $lng");
      }
    } catch (e) {
      print("Geocoding Error: $e");
    }
  }

  void _showPlaceInfoDialog(String address, String inTime, double lat, double lng) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Place Information"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(address.trim().isNotEmpty ? address : "Address not available"),
              SizedBox(height: 10),
              Text(inTime),
              SizedBox(height: 10),
              Text("Latitude: $lat"),
              Text("Longitude: $lng"),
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
          Get.offAll(DashBoardScreen());
          return false;
        },
        child: Scaffold(
          appBar: AppBar(
            title: Text("Customer Route Map"),
            leading: IconButton(
              onPressed: () {
                Get.to(CustomerListScreen());
              },
              icon: Icon(CupertinoIcons.back),
            ),
          ),
          body: Stack(
            children: [
              GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: _initialPosition,
                  zoom: 50,
                ),
                polylines: _polylines,
                markers: _markers,
                onMapCreated: (GoogleMapController controller) {
                  _mapController = controller;
                  print("Map created, initial position: $_initialPosition");
                },
              ),
              if (_markers.isEmpty && !_googleMapsController.isLoading7.value)
                Center(
                  child: Card(
                    color: Colors.red,
                    child: Text(
                      " This party was not added from the mobile, so its location data is not available.",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: Get.width/20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    });
  }
}