import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../providers/track_provider.dart';

class MapScreen extends StatefulWidget {
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController mapController = MapController();
  // 서울 시청 좌표로 초기값 설정
  final LatLng initialPosition = LatLng(37.5665, 126.9780);
  double currentZoom = 13.0;  // 현재 줌 레벨 저장

  @override
  Widget build(BuildContext context) {
    return Consumer<TrackProvider>(
      builder: (context, trackProvider, child) {
        final currentTrack = trackProvider.currentTrack;
        final trackHistory = trackProvider.trackHistory; // 경로 변수
        final List<LatLng> pathPoints = trackHistory // 경로를 위한 좌표 리스트
            .map((track) => LatLng(track.lati, track.longi))
            .toList();

        // 현재 트랙 데이터가 있으면 해당 위치로 지도 이동
        if (currentTrack != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            mapController.move(
              LatLng(currentTrack.lati, currentTrack.longi),
              mapController.camera.zoom, // 현재 줌 레벨을 유지하면서 위치만 이동
            );
          });
        }

        return FlutterMap(
          mapController: mapController,
          options: MapOptions(
            initialCenter: initialPosition,
            initialZoom: 13.0,
            onPositionChanged: (MapPosition position, bool hasGesture) {
              if (hasGesture && position.zoom != null) {
                // 사용자가 줌을 변경할 때 현재 줌 레벨 저장
                setState(() {
                  currentZoom = position.zoom!;
                });
              }
            },
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'dev.fleaflet.flutter_map.example',
            ),
            if (currentTrack != null) // 현재 트랙 데이터가 있을 때만 마커 표시
              MarkerLayer(
                markers: [
                  Marker(
                    point: LatLng(currentTrack.lati, currentTrack.longi),
                    width: 12,
                    height: 12,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.indigoAccent[700],
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            if (pathPoints.length > 1) // 경로 표시를 위한 PolylineLayer
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: pathPoints,
                    color: Colors.indigoAccent.shade700.withOpacity(0.6),
                    strokeWidth: 2.0,
                  ),
                ],
              ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    mapController.dispose();
    super.dispose();
  }
}