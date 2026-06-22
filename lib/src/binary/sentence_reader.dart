import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import '../models/ros_sentence.dart';
import 'word_codec.dart';

/// Wraps a [Socket] and emits [RosSentence] objects by buffering the raw byte
/// stream and splitting it on zero-length word boundaries.
class SentenceReader {
  final Socket _socket;

  // Raw byte buffer — bytes arrive in arbitrary chunks from TCP.
  final _buffer = <int>[];

  final _controller = StreamController<RosSentence>();

  late final StreamSubscription<Uint8List> _sub;

  SentenceReader(this._socket) {
    _sub = _socket.cast<Uint8List>().listen(
      _onData,
      onError: _controller.addError,
      onDone: _controller.close,
    );
  }

  /// Stream of decoded [RosSentence] objects from the router.
  Stream<RosSentence> get sentences => _controller.stream;

  void _onData(Uint8List chunk) {
    _buffer.addAll(chunk);
    _tryParseSentences();
  }

  void _tryParseSentences() {
    // Keep trying to extract complete sentences from the buffer.
    while (true) {
      final result = _tryParseSentence();
      if (result == null) break;
      _controller.add(result);
    }
  }

  /// Attempts to parse one complete sentence from [_buffer].
  ///
  /// Returns the sentence and removes consumed bytes from [_buffer],
  /// or returns `null` if more data is needed.
  RosSentence? _tryParseSentence() {
    final bytes = Uint8List.fromList(_buffer);
    int pos = 0;
    final words = <String>[];

    while (true) {
      if (pos >= bytes.length) return null; // need more data

      final (len, consumed) = WordCodec.decodeLength(bytes, pos);
      final start = pos + consumed;

      if (len == 0) {
        // Zero-length word = sentence terminator
        // Remove consumed bytes from the buffer
        _buffer.removeRange(0, start);
        return RosSentence(words);
      }

      final end = start + len;
      if (end > bytes.length) return null; // incomplete word — wait for more

      final word = utf8.decode(bytes.sublist(start, end));
      words.add(word);
      pos = end;
    }
  }

  Future<void> close() async {
    await _sub.cancel();
    await _controller.close();
  }
}
