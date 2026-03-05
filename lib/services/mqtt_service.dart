import 'package:flutter/foundation.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';
import 'dart:convert';
import '../models/track_data.dart';

class MqttService {
  final String broker;
  final int port;
  final String topic;
  MqttServerClient? client;
  final Function(TrackData) onDataReceived;

  bool _isConnected = false;

  MqttService({
    required this.broker,
    required this.port,
    required this.topic,
    required this.onDataReceived,
  });

  Future<void> connect() async {
    print('MQTT 연결 시작: $broker:$port'); // 연결 시도 로그

    // 웹 환경인 경우 예외 처리
    if (kIsWeb) {
      print('웹 환경에서는 MQTT 연결을 지원하지 않습니다.');
      return;
    }

    client = MqttServerClient(broker, 'flutter_client_${DateTime
        .now()
        .millisecondsSinceEpoch}'); // 클라이언트 식별자 추가
    client!.port = port;
    client!.logging(on: true);
    client!.keepAlivePeriod = 60;
    client!.autoReconnect = true; // 자동 재연결 활성화

    try {
      final connectResult = await client!.connect();

      if (connectResult != null) {
        _isConnected = true;
        print('Connected to MQTT Broker');

        client!.subscribe(topic, MqttQos.atMostOnce);

        client!.updates!.listen(
              (List<MqttReceivedMessage<MqttMessage>> c) {
            final MqttPublishMessage message = c[0]
                .payload as MqttPublishMessage;
            final String payload = MqttPublishPayload.bytesToStringAsString(
                message.payload.message);

            try {
              final data = TrackData.fromJson(json.decode(payload));
              onDataReceived(data);
            } catch (e) {
              print('Error parsing MQTT message: $e');
              print('Received payload: $payload');
            }
          },
          onError: (error) {
            print('MQTT message listening error: $error');
            _isConnected = false;
          },
          cancelOnError: true,
        );
      } else {
        print('Connection failed');
      }
    } catch (e) {
      print('MQTT Connection Exception: $e');
      _isConnected = false;
    }
  }

// 연결 상태 getter 추가
  bool get isConnected => _isConnected;

  void disconnect() {
    client?.disconnect();
    _isConnected = false;
  }
}