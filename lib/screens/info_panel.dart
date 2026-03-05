import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/track_provider.dart';

class InfoPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<TrackProvider>(
      builder: (context, trackProvider, child) {
        final track = trackProvider.currentTrack;
        if (track == null) return Container();

        return Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('UAM ${track.uamNo}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 7),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          SizedBox(width: 20),
                          SizedBox(
                            width: 90, // 위도를 위한 고정 너비
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('위도', style: TextStyle(fontWeight: FontWeight.bold)),
                                Text('${track.lati.toStringAsFixed(1)}°'),
                              ],
                            ),
                          ),
                          SizedBox(width: 20),
                          SizedBox(
                            width: 90, // 경도를 위한 고정 너비
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('경도', style: TextStyle(fontWeight: FontWeight.bold)),
                                Text('${track.longi.toStringAsFixed(1)}°'),
                              ],
                            ),
                          ),
                          SizedBox(width: 20),
                          SizedBox(
                            width: 90, // 고도를 위한 고정 너비
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('고도', style: TextStyle(fontWeight: FontWeight.bold)),
                                Text('${track.alti.toStringAsFixed(1)} m'),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          SizedBox(width: 20),
                          SizedBox(
                            width: 70,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('속도', style: TextStyle(fontWeight: FontWeight.bold)),
                                Text('${track.speed.toStringAsFixed(1)} km/h'),
                              ],
                            ),
                          ),
                          SizedBox(width: 50),
                          SizedBox(
                            width: 70,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('방향', style: TextStyle(fontWeight: FontWeight.bold)),
                                Text('${track.heading.toStringAsFixed(1)}°'),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 7),
                      Row(
                        // mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SizedBox(width: 180),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('${track.currentTime}'),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}