import 'dart:math';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

class MQTTService {
  final String userId;
  late MqttServerClient client;
  Function(String message)? onMessageReceived;

  MQTTService(this.userId) {
    final clientId = 'client_${userId}_${Random().nextInt(99999)}';
    client = MqttServerClient('broker.hivemq.com', clientId);
  }

  String generateTopic(String userA, String userB) {
    final sorted = [userA, userB]..sort();
    return 'chat/${sorted.join("_")}';
  }

  Future<void> connect(String otherUserId) async {
    final topic = generateTopic(userId, otherUserId);
    print('[MQTT] Connecting with ID: ${client.clientIdentifier}');
    print('[MQTT] Subscribing to: $topic');

    client.port = 1883;
    client.keepAlivePeriod = 30;
    client.onDisconnected = () => print('[MQTT] Disconnected');
    client.onConnected = () => print('[MQTT] Connected');
    client.onSubscribed = (t) => print('[MQTT] Subscribed to $t');

    final connMessage = MqttConnectMessage()
        .withClientIdentifier(client.clientIdentifier!)
        .startClean()
        .withWillQos(MqttQos.atLeastOnce);
    client.connectionMessage = connMessage;

    try {
      await client.connect();
    } catch (e) {
      print('[MQTT] Connection failed: $e');
      client.disconnect();
      return;
    }

    if (client.connectionStatus!.state == MqttConnectionState.connected) {
      client.subscribe(topic, MqttQos.atLeastOnce);
      client.updates!.listen((List<MqttReceivedMessage<MqttMessage>> messages) {
        final recMsg = messages[0].payload as MqttPublishMessage;
        final payload =
            MqttPublishPayload.bytesToStringAsString(recMsg.payload.message);
        if (onMessageReceived != null) {
          onMessageReceived!(payload);
        }
      });
    } else {
      print('[MQTT] Connection failed: ${client.connectionStatus}');
    }
  }

  void sendMessage(String otherUserId, String message) {
    final topic = generateTopic(userId, otherUserId);
    final builder = MqttClientPayloadBuilder();
    builder.addString('$userId: $message');

    print('[MQTT] Publishing to $topic: $message');
    client.publishMessage(topic, MqttQos.atLeastOnce, builder.payload!);
  }
}
