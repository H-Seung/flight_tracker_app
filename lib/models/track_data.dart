import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class TrackData {
  final String version;
  final String currentTime;
  final int uamNo;
  final int count;
  final String callSign;
  final String squawk;
  final String hex;
  final double lati;
  final double longi;
  final double alti;
  final double speed;
  final double heading;
  final double climb;
  final int alarm;

  TrackData({
    required this.version,
    required this.currentTime,
    required this.uamNo,
    required this.count,
    required this.callSign,
    required this.squawk,
    required this.hex,
    required this.lati,
    required this.longi,
    required this.alti,
    required this.speed,
    required this.heading,
    required this.climb,
    required this.alarm,
  });

  factory TrackData.fromJson(Map<String, dynamic> json) {
    return TrackData(
      version: json['version'] as String,
      currentTime: json['current_time'] as String,
      uamNo: json['uam_no'] as int,
      count: json['count'] as int,
      callSign: json['call_sign'] as String,
      squawk: json['squawk'] as String,
      hex: json['hex'] as String,
      lati: (json['lati'] as num).toDouble(),
      longi: (json['longi'] as num).toDouble(),
      alti: (json['alti'] as num).toDouble(),
      speed: (json['speed'] as num).toDouble(),
      heading: (json['heading'] as num).toDouble(),
      climb: (json['climb'] as num).toDouble(),
      alarm: json['alarm'] as int,
    );
  }
}