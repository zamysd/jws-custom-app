import 'dart:async';
import 'package:flutter/material.dart';
import '../../../services/udp_jws_service.dart';
import '../../../protocols/hex_codec.dart';

class JwsDebugPage extends StatefulWidget {
  const JwsDebugPage({super.key});

  @override
  State<JwsDebugPage> createState() => _JwsDebugPageState();
}

class _JwsDebugPageState extends State<JwsDebugPage> {
  final _service = UdpJwsService();
  final _ip = TextEditingController(text: '192.168.4.1');
  final _targetPort = TextEditingController(text: '7500');
  final _localPort = TextEditingController(text: '7700');
  final _hex = TextEditingController();
  final List<String> _logs = [];
  StreamSubscription<UdpJwsMessage>? _sub;
  bool _bound = false;

  @override
  void initState() {
    super.initState();
    _sub = _service.messages.listen((m) {
      final t = '${m.time.hour.toString().padLeft(2, '0')}:${m.time.minute.toString().padLeft(2, '0')}:${m.time.second.toString().padLeft(2, '0')}';
      setState(() {
        _logs.insert(0, '[$t] ${m.direction} ${m.address.address}:${m.port}\nHEX: ${m.hex}\nASCII: ${m.ascii}');
      });
    });
  }

  Future<void> _bind() async {
    try {
      await _service.bind(localPort: int.parse(_localPort.text));
      setState(() => _bound = true);
      _snack('UDP listener aktif pada port ${_localPort.text}');
    } catch (e) {
      _snack('Gagal bind: $e');
    }
  }

  Future<void> _send() async {
    try {
      final payload = HexCodec.parse(_hex.text);
      if (payload.isEmpty) {
        _snack('Isi payload HEX terlebih dahulu.');
        return;
      }
      final sent = await _service.send(
        payload: payload,
        targetIp: _ip.text.trim(),
        targetPort: int.parse(_targetPort.text),
      );
      _snack('$sent byte terkirim');
    } catch (e) {
      _snack('Gagal mengirim: $e');
    }
  }

  void _snack(String value) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));
  }

  @override
  void dispose() {
    _sub?.cancel();
    _service.dispose();
    _ip.dispose();
    _targetPort.dispose();
    _localPort.dispose();
    _hex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('JWS Custom — UDP Debug')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Target JWS', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  TextField(controller: _ip, decoration: const InputDecoration(labelText: 'IP JWS')),
                  TextField(controller: _targetPort, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Target port')),
                  TextField(controller: _localPort, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Local/source port')),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: _bind,
                    icon: Icon(_bound ? Icons.check_circle : Icons.wifi_tethering),
                    label: Text(_bound ? 'Listener aktif' : 'Bind UDP listener'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Raw packet tester', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('Masukkan payload HEX hasil capture. Jangan gunakan command tebakan pada perangkat produksi.'),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _hex,
                    minLines: 4,
                    maxLines: 8,
                    decoration: const InputDecoration(
                      labelText: 'Payload HEX',
                      hintText: 'Contoh format: AA BB CC DD',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(onPressed: _send, icon: const Icon(Icons.send), label: const Text('Kirim UDP')),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Expanded(child: Text('Communication Log', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
              TextButton(onPressed: () => setState(_logs.clear), child: const Text('Clear')),
            ],
          ),
          ..._logs.map((e) => Card(child: Padding(padding: const EdgeInsets.all(12), child: SelectableText(e)))),
          if (_logs.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: Text('Belum ada TX/RX.')),
            ),
        ],
      ),
    );
  }
}
