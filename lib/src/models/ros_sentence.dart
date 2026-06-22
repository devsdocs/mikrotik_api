/// A single RouterOS sentence — a list of words exchanged over the binary API.
///
/// A sentence is terminated by a zero-length word. Each word is prefixed with
/// its encoded byte-length using the RouterOS variable-length encoding scheme.
class RosSentence {
  /// The words in this sentence (excluding the terminating zero-length word).
  final List<String> words;

  const RosSentence(this.words);

  /// Convenience: first word (the command or reply type, e.g. `!re`, `!done`).
  String get firstWord => words.isNotEmpty ? words.first : '';

  /// True when this is a reply sentence (starts with `!`).
  bool get isReply => firstWord.startsWith('!');

  /// True when this is the final sentence for a command.
  bool get isDone => firstWord == '!done';

  /// True when this sentence carries data records.
  bool get isRe => firstWord == '!re';

  /// True when this sentence is a trap (error).
  bool get isTrap => firstWord == '!trap';

  /// True when this sentence is a fatal disconnect notice.
  bool get isFatal => firstWord == '!fatal';

  /// True when this is an empty reply (RouterOS 7.18+, `!empty`).
  bool get isEmpty => firstWord == '!empty';

  /// Parse attribute words (`=name=value`) into a [Map].
  ///
  /// API attribute words (`.tag=…`) are included with their dot-prefixed key.
  Map<String, String> get attributes {
    final map = <String, String>{};
    for (final word in words.skip(1)) {
      if (word.startsWith('=')) {
        final rest = word.substring(1); // strip leading =
        final idx = rest.indexOf('=');
        if (idx >= 0) {
          map[rest.substring(0, idx)] = rest.substring(idx + 1);
        } else {
          map[rest] = '';
        }
      } else if (word.startsWith('.')) {
        // API attribute word, e.g. .tag=2
        final idx = word.indexOf('=');
        if (idx >= 0) {
          map[word.substring(0, idx)] = word.substring(idx + 1);
        }
      }
    }
    return map;
  }

  /// The `.tag` value if present, otherwise `null`.
  String? get tag => attributes['.tag'];

  @override
  String toString() => 'RosSentence(${words.join(', ')})';
}
