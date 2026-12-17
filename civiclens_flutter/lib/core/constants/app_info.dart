/// Central product configuration for CivicLens.
///
/// Verified contact details are added here once confirmed. Nothing is
/// invented — empty values simply hide the corresponding UI.
abstract final class CivicConfig {
  static const appName = 'CivicLens';
  static const tagline =
      'See the issue. Report the problem. Improve your campus.';
  static const heroHeadline = 'Make Your Campus a Better Place.';
  static const heroDescription =
      'Discover campus issues, report problems, and help build a smarter, '
      'cleaner, better-connected campus community.';

  /// Contact details — fill in verified values before publishing.
  static const contactEmail = '';
  static const contactName = 'Chirag Chouksey';

  /// Social links — empty until real profiles exist.
  static const Map<String, String> socialLinks = {};
}
