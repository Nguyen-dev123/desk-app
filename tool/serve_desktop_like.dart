import 'dart:io';

const _startPort = 8765;
const _endPort = 8799;

Future<void> main() async {
  final webRoot = Directory('build/web');
  if (!webRoot.existsSync()) {
    stderr.writeln('Missing build/web. Run: flutter build web');
    exitCode = 1;
    return;
  }

  final server = await _bindServer();
  final url = 'http://localhost:${server.port}/';

  stdout.writeln('Excel to CMT Tool is running at $url');
  stdout.writeln('Close this terminal window to stop the app server.');

  await Process.start(
    'open',
    ['-na', 'Google Chrome', '--args', '--app=$url'],
    mode: ProcessStartMode.detached,
  );

  await for (final request in server) {
    await _handleRequest(request, webRoot);
  }
}

Future<HttpServer> _bindServer() async {
  for (var port = _startPort; port <= _endPort; port++) {
    try {
      return await HttpServer.bind(InternetAddress.loopbackIPv4, port);
    } on SocketException {
      continue;
    }
  }

  throw StateError('No free port found between $_startPort and $_endPort');
}

Future<void> _handleRequest(HttpRequest request, Directory webRoot) async {
  final response = request.response;

  try {
    if (request.method != 'GET' && request.method != 'HEAD') {
      response.statusCode = HttpStatus.methodNotAllowed;
      return;
    }

    final path = _requestPath(request.uri);
    final file = File('${webRoot.path}/$path');

    if (!file.existsSync()) {
      response.statusCode = HttpStatus.notFound;
      return;
    }

    response.headers.contentType = _contentType(path);

    if (request.method == 'GET') {
      await response.addStream(file.openRead());
    }
  } finally {
    await response.close();
  }
}

String _requestPath(Uri uri) {
  var path = uri.path == '/' ? '/index.html' : uri.path;
  path = Uri.decodeComponent(path);

  final segments = path
      .split('/')
      .where((segment) => segment.isNotEmpty && segment != '..')
      .toList();

  return segments.join('/');
}

ContentType _contentType(String path) {
  final extension = path.split('.').last.toLowerCase();

  return switch (extension) {
    'html' => ContentType.html,
    'js' => ContentType('application', 'javascript', charset: 'utf-8'),
    'json' => ContentType.json,
    'css' => ContentType('text', 'css', charset: 'utf-8'),
    'png' => ContentType('image', 'png'),
    'ico' => ContentType('image', 'x-icon'),
    'wasm' => ContentType('application', 'wasm'),
    _ => ContentType.binary,
  };
}
