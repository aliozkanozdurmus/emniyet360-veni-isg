import 'dart:convert';

class JwtUtils {
  static bool isTokenValid(String token) {
    final parts = token.split('.');
    if (parts.length != 3) {
      return false;
    }

    try {
      final payload = _decodeBase64(parts[1]);
      final jsonMap = json.decode(payload) as Map<String, dynamic>;
      final exp = jsonMap['exp'];
      if (exp is int) {
        final expiry = DateTime.fromMillisecondsSinceEpoch(exp * 1000, isUtc: true);
        return expiry.isAfter(DateTime.now().toUtc());
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  static String _decodeBase64(String input) {
    final normalized = base64Url.normalize(input);
    final bytes = base64Url.decode(normalized);
    return utf8.decode(bytes);
  }
}
