import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';

/// Widget universal untuk menampilkan gambar menu dari:
/// 1. Data URI base64 (`data:image/...;base64,...`) hasil unggah/foto sendiri (Web & Android)
/// 2. Asset lokal (`assets/images/...`)
/// 3. Fallback emoji jika tidak ada gambar atau gagal dimuat.
class MenuImage extends StatelessWidget {
  final String? imageSource;
  final String fallbackEmoji;
  final double fallbackFontSize;
  final BoxFit fit;
  final Widget? fallbackWidget;

  static final Map<String, Uint8List> _memoryCache = {};

  const MenuImage({
    super.key,
    required this.imageSource,
    this.fallbackEmoji = '🥤',
    this.fallbackFontSize = 28,
    this.fit = BoxFit.cover,
    this.fallbackWidget,
  });

  static Uint8List? _decodeDataUri(String uri) {
    final cached = _memoryCache[uri];
    if (cached != null) return cached;
    try {
      final commaIndex = uri.indexOf(',');
      if (commaIndex == -1) return null;
      final bytes = base64Decode(uri.substring(commaIndex + 1));
      if (_memoryCache.length > 60) {
        _memoryCache.clear();
      }
      _memoryCache[uri] = bytes;
      return bytes;
    } catch (_) {
      return null;
    }
  }

  static bool isCustomDataUri(String? source) =>
      source != null && source.startsWith('data:image');

  @override
  Widget build(BuildContext context) {
    final src = imageSource;
    if (src == null || src.isEmpty) {
      return _buildFallback();
    }

    if (isCustomDataUri(src)) {
      final bytes = _decodeDataUri(src);
      if (bytes != null) {
        return Image.memory(
          bytes,
          fit: fit,
          gaplessPlayback: true,
          errorBuilder: (_, _, _) => _buildFallback(),
        );
      }
      return _buildFallback();
    }

    return Image.asset(
      src,
      fit: fit,
      errorBuilder: (_, _, _) => _buildFallback(),
    );
  }

  Widget _buildFallback() {
    if (fallbackWidget != null) return fallbackWidget!;
    return Center(
      child: Text(
        fallbackEmoji,
        style: TextStyle(fontSize: fallbackFontSize),
      ),
    );
  }
}
