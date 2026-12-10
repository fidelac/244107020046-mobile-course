String routeFromMessage(Map<String, dynamic> data) {
  final rawRoute = data['route'];

  if (rawRoute is! String) {
    return '/';
  }

  final route = rawRoute.trim();

  if (route.isEmpty || route.length > 128) {
    return '/';
  }

  final normalized = route.startsWith('/') ? route : '/$route';
  final uri = Uri.tryParse(normalized);

  if (uri == null ||
      uri.hasScheme ||
      uri.hasAuthority ||
      uri.hasQuery ||
      uri.hasFragment) {
    return '/';
  }

  final path = uri.path;

  if (path == '/' || path == '/ai-assistant') {
    return path;
  }

  final announcementMatch = RegExp(r'^/pengumuman/([A-Za-z0-9_-]{1,64})$')
      .firstMatch(path);

  if (announcementMatch != null) {
    return path;
  }

  return '/';
}
