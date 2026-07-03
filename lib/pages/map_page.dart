import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

class MapPage extends StatefulWidget {

  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();

}

class _MapPageState extends State<MapPage> {

  LatLng currentLocation = LatLng(
    -6.3590,
    106.6950,
  );

  bool loading = true;

  @override
  void initState() {

    super.initState();

    getLocation();

  }

  Future<void> getLocation() async {

    bool serviceEnabled;

    LocationPermission permission;

    serviceEnabled =
        await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {

      return;

    }

    permission =
        await Geolocator.checkPermission();

    if (permission ==
        LocationPermission.denied) {

      permission =
          await Geolocator.requestPermission();

    }

    Position position =
        await Geolocator.getCurrentPosition();

    setState(() {

      currentLocation = LatLng(

        position.latitude,

        position.longitude,

      );

      loading = false;

    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title:

            const Text(

          "Pertemuan 14 Maps",

        ),

        centerTitle: true,

      ),

      body:

          loading

              ? const Center(

                  child:

                      CircularProgressIndicator(),

                )

              : FlutterMap(

                  options: MapOptions(

                    initialCenter:

                        currentLocation,

                    initialZoom: 16,

                  ),

                  children: [

                    TileLayer(

                      urlTemplate:

                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',

                    ),

                    MarkerLayer(

                      markers: [

                        Marker(

                          point:

                              currentLocation,

                          width: 80,

                          height: 80,

                          child: const Icon(

                            Icons.location_on,

                            color: Colors.red,

                            size: 50,

                          ),

                        ),

                      ],

                    ),

                  ],

                ),

      floatingActionButton:

          FloatingActionButton(

        onPressed: () {

          getLocation();

        },

        child: const Icon(

          Icons.my_location,

        ),

      ),

    );

  }

}