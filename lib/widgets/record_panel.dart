import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:share_plus/share_plus.dart';

/// Record yourself, play it back, and send it to a teacher.
class RecordPanel extends StatefulWidget {
  final String id;
  const RecordPanel({super.key, required this.id});

  @override
  State<RecordPanel> createState() => _RecordPanelState();
}

class _RecordPanelState extends State<RecordPanel> {
  final _recorder = AudioRecorder();
  final _player = AudioPlayer();
  bool _recording = false;
  String? _path;

  @override
  void dispose() {
    _recorder.dispose();
    _player.dispose();
    super.dispose();
  }

  Future<void> _toggle() async {
    if (_recording) {
      final path = await _recorder.stop();
      if (!mounted) return;
      setState(() {
        _recording = false;
        _path = path;
      });
      return;
    }
    if (!await _recorder.hasPermission()) return;
    final dir = await getTemporaryDirectory();
    await _player.stop();
    await _recorder.start(const RecordConfig(),
        path: '${dir.path}/${widget.id}.m4a');
    if (!mounted) return;
    setState(() => _recording = true);
  }

  @override
  Widget build(BuildContext context) {
    final path = _path;
    return Wrap(
      spacing: 8,
      alignment: WrapAlignment.center,
      children: [
        FilledButton.icon(
          onPressed: _toggle,
          icon: Icon(_recording ? Icons.stop : Icons.mic),
          label: Text(_recording ? 'থামান' : 'রেকর্ড'),
        ),
        if (path != null && !_recording) ...[
          OutlinedButton(
            onPressed: () => _player.play(DeviceFileSource(path)),
            child: const Text('আমার পড়া শুনুন'),
          ),
          OutlinedButton(
            onPressed: () => Share.shareXFiles([XFile(path)],
                text: 'আমার তিলাওয়াত: ${widget.id}'),
            child: const Text('শিক্ষককে পাঠান'),
          ),
        ],
      ],
    );
  }
}
