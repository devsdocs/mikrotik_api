import 'dart:typed_data';

/// Encodes and decodes the RouterOS variable-length word-length prefix.
///
/// The encoding scheme (from the RouterOS manual):
///
/// | Value range           | Bytes | Encoding                          |
/// |-----------------------|-------|-----------------------------------|
/// | 0x00 – 0x7F           | 1     | `len`                             |
/// | 0x80 – 0x3FFF         | 2     | `len | 0x8000`                    |
/// | 0x4000 – 0x1FFFFF     | 3     | `len | 0xC00000`                  |
/// | 0x200000 – 0xFFFFFFF  | 4     | `len | 0xE0000000`                |
/// | ≥ 0x10000000          | 5     | `0xF0` + 4-byte big-endian length |
abstract final class WordCodec {
  /// Encodes [length] into bytes using the RouterOS length-prefix scheme.
  static Uint8List encodeLength(int length) {
    if (length < 0) throw ArgumentError('length must be non-negative');

    if (length <= 0x7F) {
      return Uint8List.fromList([length]);
    }
    if (length <= 0x3FFF) {
      final v = length | 0x8000;
      return Uint8List.fromList([(v >> 8) & 0xFF, v & 0xFF]);
    }
    if (length <= 0x1FFFFF) {
      final v = length | 0xC00000;
      return Uint8List.fromList([(v >> 16) & 0xFF, (v >> 8) & 0xFF, v & 0xFF]);
    }
    if (length <= 0xFFFFFFF) {
      final v = length | 0xE0000000;
      return Uint8List.fromList([
        (v >> 24) & 0xFF,
        (v >> 16) & 0xFF,
        (v >> 8) & 0xFF,
        v & 0xFF,
      ]);
    }
    // 5-byte encoding
    return Uint8List.fromList([
      0xF0,
      (length >> 24) & 0xFF,
      (length >> 16) & 0xFF,
      (length >> 8) & 0xFF,
      length & 0xFF,
    ]);
  }

  /// Decodes the length prefix from [bytes] starting at [offset].
  ///
  /// Returns `(decodedLength, bytesConsumed)`.
  static (int length, int consumed) decodeLength(Uint8List bytes, int offset) {
    if (offset >= bytes.length) {
      throw StateError('Buffer too short to decode length prefix');
    }

    final first = bytes[offset];

    if (first < 0x80) {
      return (first, 1);
    }
    if (first < 0xC0) {
      _checkBounds(bytes, offset, 2);
      final val = ((first & 0x3F) << 8) | bytes[offset + 1];
      return (val, 2);
    }
    if (first < 0xE0) {
      _checkBounds(bytes, offset, 3);
      final val =
          ((first & 0x1F) << 16) | (bytes[offset + 1] << 8) | bytes[offset + 2];
      return (val, 3);
    }
    if (first < 0xF0) {
      _checkBounds(bytes, offset, 4);
      final val =
          ((first & 0x0F) << 24) |
          (bytes[offset + 1] << 16) |
          (bytes[offset + 2] << 8) |
          bytes[offset + 3];
      return (val, 4);
    }
    if (first == 0xF0) {
      _checkBounds(bytes, offset, 5);
      final val =
          (bytes[offset + 1] << 24) |
          (bytes[offset + 2] << 16) |
          (bytes[offset + 3] << 8) |
          bytes[offset + 4];
      return (val, 5);
    }

    throw StateError(
      'Received reserved control byte 0x${first.toRadixString(16).padLeft(2, '0')}',
    );
  }

  static void _checkBounds(Uint8List bytes, int offset, int need) {
    if (offset + need > bytes.length) {
      throw StateError(
        'Buffer too short: need ${offset + need} bytes, have ${bytes.length}',
      );
    }
  }
}
