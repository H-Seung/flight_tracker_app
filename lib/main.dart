import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/mqtt_service.dart';
import 'providers/track_provider.dart';
import 'screens/map_screen.dart';
import 'screens/info_panel.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UAM Tracking',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ChangeNotifierProvider(
        create: (context) => TrackProvider(),
        child: TrackingHome(),
      ),
    );
  }
}

class TrackingHome extends StatefulWidget {
  @override
  _TrackingHomeState createState() => _TrackingHomeState();
}

class _TrackingHomeState extends State<TrackingHome> {
  late MqttService mqttService;

  @override
  void initState() {
    super.initState();
    final trackProvider = Provider.of<TrackProvider>(context, listen: false);

    mqttService = MqttService(
      broker: 'localhost',  // 실제 브로커 주소로 변경
      // broker: 'ws://localhost:8083/mqtt',  // 실제 브로커 주소로 변경(웹소켓)
      port: 1883,
      // port: 8083, // 2. 웹소켓용 포트
      topic: 'uam/data',
      onDataReceived: (data) {
        trackProvider.updateTrackData(data);
      },
    );

    mqttService.connect().then((_) {
      print('MQTT 연결 시도 완료');
    }).catchError((error) {
      print('MQTT 연결 중 오류: $error');
    });
  }

  @override
  void dispose() {
    mqttService.disconnect();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('UAM 실시간 추적')),
      body: Stack(
        children: [
          MapScreen(),
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: InfoPanel(),
          ),
        ],
      ),
    );
  }
}