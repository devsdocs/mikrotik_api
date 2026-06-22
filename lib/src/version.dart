/// Represents a parsed RouterOS version number, e.g. `7.14.3` or `6.49.10`.
///
/// Used to gate version-specific API behaviours such as:
/// - REST API availability (≥ 7.1beta4)
/// - Plain-text login (≥ 6.43)
/// - `!empty` reply type (≥ 7.18)
class RouterOsVersion implements Comparable<RouterOsVersion> {
  final int major;
  final int minor;
  final int patch;

  /// Whether this is a beta build (e.g. `7.1beta4`).
  final bool isBeta;

  const RouterOsVersion(
    this.major,
    this.minor, [
    this.patch = 0,
    this.isBeta = false,
  ]);

  /// Parses a RouterOS version string such as `"7.14.3"` or `"7.1beta4 (development)"`.
  ///
  /// Returns `null` if parsing fails.
  static RouterOsVersion? tryParse(String version) {
    // Strip parenthesised suffix like " (development)"
    final clean = version.split(' ').first.trim();

    // Split on dots
    final parts = clean.split('.');
    if (parts.isEmpty) return null;

    final major = int.tryParse(parts[0]);
    if (major == null) return null;

    if (parts.length < 2) {
      return RouterOsVersion(major, 0);
    }

    // Second part might be "1beta4" — strip non-digit suffix
    final minorRaw = parts[1];
    final betaIdx = minorRaw.indexOf(RegExp(r'[^0-9]'));
    final isBeta = betaIdx != -1;
    final minorStr = isBeta ? minorRaw.substring(0, betaIdx) : minorRaw;
    final minor = int.tryParse(minorStr) ?? 0;

    if (parts.length < 3) {
      return RouterOsVersion(major, minor, 0, isBeta);
    }

    final patch = int.tryParse(parts[2]) ?? 0;
    return RouterOsVersion(major, minor, patch, isBeta);
  }

  /// Parses and throws [FormatException] on failure.
  static RouterOsVersion parse(String version) {
    final v = tryParse(version);
    if (v == null) {
      throw FormatException('Cannot parse RouterOS version: $version');
    }
    return v;
  }

  // ── Well-known version gates ───────────────────────────────────────────────

  /// REST API is available from v7.1beta4 onwards.
  bool get supportsRestApi => this >= const RouterOsVersion(7, 1, 0, true);

  /// HTTP (non-SSL) access to REST API was added in v7.9.
  bool get supportsRestHttp => this >= const RouterOsVersion(7, 9);

  /// Plain-text password login (post-6.43 style) is used from v6.43 onwards.
  bool get usesPlainTextLogin => this >= const RouterOsVersion(6, 43);

  /// `!empty` reply type introduced in v7.18.
  bool get supportsEmptyReply => this >= const RouterOsVersion(7, 18);

  // ── Comparison ────────────────────────────────────────────────────────────

  @override
  int compareTo(RouterOsVersion other) {
    final cmpMajor = major.compareTo(other.major);
    if (cmpMajor != 0) return cmpMajor;
    final cmpMinor = minor.compareTo(other.minor);
    if (cmpMinor != 0) return cmpMinor;
    final cmpPatch = patch.compareTo(other.patch);
    if (cmpPatch != 0) return cmpPatch;
    // beta < stable
    if (isBeta && !other.isBeta) return -1;
    if (!isBeta && other.isBeta) return 1;
    return 0;
  }

  bool operator <(RouterOsVersion other) => compareTo(other) < 0;
  bool operator <=(RouterOsVersion other) => compareTo(other) <= 0;
  bool operator >(RouterOsVersion other) => compareTo(other) > 0;
  bool operator >=(RouterOsVersion other) => compareTo(other) >= 0;

  @override
  bool operator ==(Object other) =>
      other is RouterOsVersion && compareTo(other) == 0;

  @override
  int get hashCode => Object.hash(major, minor, patch, isBeta);

  @override
  String toString() =>
      '$major.$minor${patch > 0 ? '.$patch' : ''}${isBeta ? 'beta' : ''}';
}
