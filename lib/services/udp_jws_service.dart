import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

class UdpJwsMessage {
  final DateTime time;
  final String direction;
  final InternetAddress address;
  final int port;
  final Uint8List data;

  UdpJwsMessage({
    required this.time,
    required this.direction,
    required this.address,
    required this.port,
    required this.data,
  });

  String get hex => data.map((b) => b.toRadixString(16).padLeft(2, '0')).join(' ').toUpperCase();
  String get ascii => data.map((b) => b >= 32 && b <= 126 ? String.fromCharCode(b) : '.').join();
}

class UdpJwsService {
  RawDatagramSocket? _socket;
  final _controller = StreamController<UdpJwsMessage>.broadcast();

  Stream<UdpJwsMessage> get messages => _controller.stream;
  bool get isBound => _socket != null;

  Future<void> bind({int localPort = 7700}) async {
    await close();
    _socket = await RawDatagramSocket.bind(
      InternetAddress.anyIPv4,
      localPort,
      reuseAddress: true,
      reusePort: false,
    );

    _socket!.broadcastEnabled = true;
    _socket!.listen((event) {
      if (event == RawSocketEvent.read) {
        Datagram? datagram;
        while ((datagram = _socket!.receive()) != null) {
          final d = datagram!;
          _controller.add(UdpJwsMessage(
            time: DateTime.now(),
            direction: 'RX',
            address: d.address,
            port: d.port,
            data: Uint8List.fromList(d.data),
          ));
        }
      }
    });
  }

  Future<int> send({
    required Uint8List payload,
    String targetIp = '192.168.4.1',
    int targetPort = 7500,
  }) async {
    if (_socket == null) {
      await bind();
    }
    final target = InternetAddress(targetIp);
    final sent = _socket!.send(payload, target, targetPort);
    _controller.add(UdpJwsMessage(
      time: DateTime.now(),
      direction: 'TX',
      address: target,
      port: targetPort,
      data: payload,
    ));
    return sent;
  }

  Future<void> close() async {
    _socket?.close();
    _socket = null;
  }

  Future<void> dispose() async {
    await close();
    await _controller.close();
  }
}
