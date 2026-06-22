import 'ros_sentence.dart';

/// The result of a RouterOS API call.
///
/// Holds the list of `!re` data sentences and indicates whether the command
/// completed with `!done` or raised a `!trap`.
class RosResponse {
  /// All `!re` records returned by the router.
  final List<Map<String, String>> records;

  /// The attributes attached to the `!done` sentence (if any).
  final Map<String, String> doneAttributes;

  /// The `!trap` sentence if the command raised an error, otherwise `null`.
  final RosSentence? trap;

  /// The raw sentences received (includes `!re`, `!done`, `!trap`, etc.).
  final List<RosSentence> rawSentences;

  const RosResponse({
    required this.records,
    required this.doneAttributes,
    this.trap,
    required this.rawSentences,
  });

  /// Whether the command completed without error.
  bool get isSuccess => trap == null;

  /// Convenience: error message from a `!trap` sentence.
  String? get errorMessage => trap?.attributes['message'];

  /// Convenience: error category from a `!trap` sentence (0–7).
  int? get errorCategory {
    final cat = trap?.attributes['category'];
    return cat != null ? int.tryParse(cat) : null;
  }

  @override
  String toString() =>
      'RosResponse(records=${records.length}, success=$isSuccess'
      '${isSuccess ? '' : ', error=$errorMessage'})';
}
