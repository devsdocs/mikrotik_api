import 'dart:typed_data';

import 'package:mikrotik_api/mikrotik_api.dart';
import 'package:mikrotik_api/src/binary/word_codec.dart';
import 'package:mikrotik_api/src/binary/sentence_builder.dart';
import 'package:test/test.dart';

void main() {
  group('RouterOsVersion', () {
    test('parses simple version', () {
      final v = RouterOsVersion.parse('7.14.3');
      expect(v.major, 7);
      expect(v.minor, 14);
      expect(v.patch, 3);
      expect(v.isBeta, isFalse);
    });

    test('parses beta version', () {
      final v = RouterOsVersion.parse('7.1beta4 (development)');
      expect(v.major, 7);
      expect(v.minor, 1);
      expect(v.isBeta, isTrue);
    });

    test('parses two-part version', () {
      final v = RouterOsVersion.parse('6.49');
      expect(v.major, 6);
      expect(v.minor, 49);
      expect(v.patch, 0);
    });

    test('tryParse returns null on garbage', () {
      expect(RouterOsVersion.tryParse('not-a-version'), isNull);
    });

    test('comparison: 7.14.3 > 6.49', () {
      final a = RouterOsVersion.parse('7.14.3');
      final b = RouterOsVersion.parse('6.49');
      expect(a > b, isTrue);
      expect(b < a, isTrue);
    });

    test('comparison: 7.1beta < 7.1', () {
      final beta = RouterOsVersion.parse('7.1beta4');
      final stable = RouterOsVersion.parse('7.1');
      expect(beta < stable, isTrue);
    });

    test('equality', () {
      expect(RouterOsVersion.parse('7.14'), RouterOsVersion.parse('7.14.0'));
    });

    test('supportsRestApi', () {
      expect(RouterOsVersion.parse('7.1beta4').supportsRestApi, isTrue);
      expect(RouterOsVersion.parse('7.14').supportsRestApi, isTrue);
      expect(RouterOsVersion.parse('6.49').supportsRestApi, isFalse);
    });

    test('usesPlainTextLogin', () {
      expect(RouterOsVersion.parse('6.43').usesPlainTextLogin, isTrue);
      expect(RouterOsVersion.parse('6.44').usesPlainTextLogin, isTrue);
      expect(RouterOsVersion.parse('6.42').usesPlainTextLogin, isFalse);
    });

    test('supportsRestHttp added in 7.9', () {
      expect(RouterOsVersion.parse('7.9').supportsRestHttp, isTrue);
      expect(RouterOsVersion.parse('7.8').supportsRestHttp, isFalse);
    });

    test('supportsEmptyReply added in 7.18', () {
      expect(RouterOsVersion.parse('7.18').supportsEmptyReply, isTrue);
      expect(RouterOsVersion.parse('7.17').supportsEmptyReply, isFalse);
    });
  });

  group('WordCodec', () {
    test('encodes and decodes 1-byte length (0)', () {
      final enc = WordCodec.encodeLength(0);
      expect(enc, [0x00]);
      final (len, consumed) = WordCodec.decodeLength(enc, 0);
      expect(len, 0);
      expect(consumed, 1);
    });

    test('encodes and decodes 1-byte length (0x7F)', () {
      final enc = WordCodec.encodeLength(0x7F);
      expect(enc.length, 1);
      final (len, _) = WordCodec.decodeLength(enc, 0);
      expect(len, 0x7F);
    });

    test('encodes and decodes 2-byte length (0x80)', () {
      final enc = WordCodec.encodeLength(0x80);
      expect(enc.length, 2);
      expect(enc[0] & 0xC0, 0x80); // first byte has 0x80 flag
      final (len, consumed) = WordCodec.decodeLength(enc, 0);
      expect(len, 0x80);
      expect(consumed, 2);
    });

    test('encodes and decodes 2-byte length (0x3FFF)', () {
      const val = 0x3FFF;
      final enc = WordCodec.encodeLength(val);
      expect(enc.length, 2);
      final (len, _) = WordCodec.decodeLength(enc, 0);
      expect(len, val);
    });

    test('encodes and decodes 3-byte length (0x4000)', () {
      const val = 0x4000;
      final enc = WordCodec.encodeLength(val);
      expect(enc.length, 3);
      final (len, consumed) = WordCodec.decodeLength(enc, 0);
      expect(len, val);
      expect(consumed, 3);
    });

    test('encodes and decodes 4-byte length (0x200000)', () {
      const val = 0x200000;
      final enc = WordCodec.encodeLength(val);
      expect(enc.length, 4);
      final (len, consumed) = WordCodec.decodeLength(enc, 0);
      expect(len, val);
      expect(consumed, 4);
    });

    test('encodes and decodes 5-byte length (0x10000000)', () {
      const val = 0x10000000;
      final enc = WordCodec.encodeLength(val);
      expect(enc.length, 5);
      expect(enc[0], 0xF0);
      final (len, consumed) = WordCodec.decodeLength(enc, 0);
      expect(len, val);
      expect(consumed, 5);
    });

    test('decoding offset works', () {
      final data = Uint8List.fromList([0xFF, 0x05, 0xFF]);
      final (len, consumed) = WordCodec.decodeLength(data, 1);
      expect(len, 5);
      expect(consumed, 1);
    });

    test('throws on reserved control byte (>= 0xF8 != 0xF0)', () {
      final data = Uint8List.fromList([0xF8]);
      expect(() => WordCodec.decodeLength(data, 0), throwsStateError);
    });
  });

  group('SentenceBuilder', () {
    test('builds a minimal command sentence', () {
      final bytes = SentenceBuilder().addCommand('/login').build();
      // Should have: length(6) + '/login' + 0x00
      expect(bytes.last, 0x00); // terminated
      expect(bytes.length, greaterThan(1));
    });

    test('builds sentence with attribute', () {
      final bytes = SentenceBuilder()
          .addCommand('/login')
          .addAttribute('name', 'admin')
          .addAttribute('password', '')
          .build();
      expect(bytes.last, 0x00);
    });

    test('proplist serialised correctly', () {
      final b = SentenceBuilder().addCommand('/ip/address/print').addProplist([
        'address',
        'interface',
      ]);
      expect(b.words, contains('.proplist=address,interface'));
    });

    test('empty proplist adds nothing', () {
      final b = SentenceBuilder().addCommand('/test').addProplist([]);
      expect(b.words.length, 1); // only command
    });

    test('tag is included', () {
      final b = SentenceBuilder().addCommand('/test').addTag(42);
      expect(b.words, contains('.tag=42'));
    });
  });

  group('RosSentence', () {
    test('isDone', () {
      final s = RosSentence(['!done']);
      expect(s.isDone, isTrue);
      expect(s.isRe, isFalse);
    });

    test('isRe with attributes', () {
      final s = RosSentence(['!re', '=.id=*1', '=address=10.0.0.1/24']);
      expect(s.isRe, isTrue);
      expect(s.attributes['.id'], '*1');
      expect(s.attributes['address'], '10.0.0.1/24');
    });

    test('isTrap', () {
      final s = RosSentence(['!trap', '=message=no such item', '=category=0']);
      expect(s.isTrap, isTrue);
      expect(s.attributes['message'], 'no such item');
    });

    test('tag extracted', () {
      final s = RosSentence(['!done', '.tag=5']);
      expect(s.tag, '5');
    });

    test('attribute with multiple equal signs in value', () {
      final s = RosSentence(['!re', '=name=iu=c3Eeg']);
      expect(s.attributes['name'], 'iu=c3Eeg');
    });

    test('isEmpty reply (7.18+)', () {
      final s = RosSentence(['!empty']);
      expect(s.isEmpty, isTrue);
    });
  });

  group('QueryBuilder', () {
    test('simple equals', () {
      final q = QueryBuilder().equals('type', 'ether');
      expect(q.build(), ['=type=ether']);
    });

    test('existence check', () {
      final q = QueryBuilder().has('comment');
      expect(q.build(), ['comment']);
    });

    test('has-not', () {
      final q = QueryBuilder().hasNot('disabled');
      expect(q.build(), ['-disabled']);
    });

    test('or combinator', () {
      final q = QueryBuilder()
          .equals('type', 'ether')
          .or(QueryBuilder().equals('type', 'vlan'));
      expect(q.build(), ['=type=ether', '=type=vlan', '#|']);
    });

    test('not', () {
      final q = QueryBuilder().equals('disabled', 'true').not();
      expect(q.build(), ['=disabled=true', '#!']);
    });

    test('toRestParam', () {
      final q = QueryBuilder().equals('dynamic', 'true');
      expect(q.toRestParam(), {
        '.query': ['=dynamic=true'],
      });
    });
  });

  group('RosResponse', () {
    test('isSuccess when no trap', () {
      const r = RosResponse(records: [], doneAttributes: {}, rawSentences: []);
      expect(r.isSuccess, isTrue);
      expect(r.errorMessage, isNull);
    });

    test('errorMessage from trap', () {
      final trap = RosSentence([
        '!trap',
        '=message=no such command',
        '=category=0',
      ]);
      final r = RosResponse(
        records: [],
        doneAttributes: {},
        trap: trap,
        rawSentences: [trap],
      );
      expect(r.isSuccess, isFalse);
      expect(r.errorMessage, 'no such command');
      expect(r.errorCategory, 0);
    });
  });
}
