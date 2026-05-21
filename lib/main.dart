import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MapScreen(),
    );
  }
}

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {

  final MapController mapController = MapController();

  // Lokasi awal
  final LatLng telkomUniversity =
      LatLng(-6.9733165, 107.6306298);

  // Tempat wisata Bandung
  final LatLng curugCimahi =
      LatLng(-6.798611, 107.575829);

  bool sedangDiTelkom = true;

  late List<Marker> markers;

  @override
  void initState() {
    super.initState();

    markers = [
      Marker(
        point: telkomUniversity,
        width: 60,
        height: 60,
        child: const Icon(
          Icons.location_pin,
          color: Colors.red,
          size: 50,
        ),
      ),
    ];
  }

  void pindahLokasi() {

    setState(() {

      markers.clear();

      if (sedangDiTelkom) {

        // pindah ke Curug Cimahi
        mapController.move(
          curugCimahi,
          15,
        );

        markers.add(
          Marker(
            point: curugCimahi,
            width: 60,
            height: 60,
            child: const Icon(
              Icons.location_pin,
              color: Colors.red,
              size: 50,
            ),
          ),
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "Berpindah ke Curug Cimahi",
            ),
            duration: Duration(seconds: 1),
          ),
        );

      } else {

        // kembali ke Telkom University
        mapController.move(
          telkomUniversity,
          15,
        );

        markers.add(
          Marker(
            point: telkomUniversity,
            width: 60,
            height: 60,
            child: const Icon(
              Icons.location_pin,
              color: Colors.red,
              size: 50,
            ),
          ),
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "Berpindah ke Telkom University",
            ),
            duration: Duration(seconds: 1),
          ),
        );
      }

      sedangDiTelkom = !sedangDiTelkom;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Stack(

        children: [

          /// MAP
          FlutterMap(
            mapController: mapController,

            options: MapOptions(
              initialCenter: telkomUniversity,
              initialZoom: 15,
            ),

            children: [

              TileLayer(
                urlTemplate:
                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName:
                    'com.example.tugas_14',
              ),

              MarkerLayer(
                markers: markers,
              ),

            ],
          ),

          /// Search bar atas ala Google Maps
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(15),

              child: Container(
                height: 55,

                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                ),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(30),

                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 6,
                    )
                  ],
                ),

                child: Row(
                  children: [

                    const Icon(Icons.menu),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Text(
                        sedangDiTelkom
                            ? "Telkom University"
                            : "Curug Cimahi",

                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    const Icon(Icons.search),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: pindahLokasi,
        child: const Icon(
          Icons.swap_horiz,
        ),
      ),
    );
  }
}