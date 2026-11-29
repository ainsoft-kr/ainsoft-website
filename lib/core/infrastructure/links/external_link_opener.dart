import 'external_link_opener_stub.dart'
    if (dart.library.js_interop) 'external_link_opener_web.dart' as platform;

typedef ExternalUrlOpener = void Function(String url);

/// Optional test hook to intercept external URL launches without platform calls.
ExternalUrlOpener? externalUrlOpenerOverride;

/// Opens [url] in a new browser tab on Web; safely no-ops on non-web targets
/// or when [url] does not use an `http`/`https` scheme.
void openExternalUrl(String url) {
  final uri = Uri.tryParse(url.trim());
  if (uri == null || (uri.scheme != 'https' && uri.scheme != 'http')) {
    return;
  }
  final normalizedUrl = uri.toString();
  final override = externalUrlOpenerOverride;
  if (override != null) {
    override(normalizedUrl);
    return;
  }
  platform.openExternalUrlImpl(normalizedUrl);
}
