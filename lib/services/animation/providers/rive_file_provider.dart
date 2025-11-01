import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rive/rive.dart';

final riveFileProvider = FutureProvider.family<RiveFile, String>(
  (Ref ref, String param) async {
    try {
      return await RiveFile.asset(param);
    } catch (e) {
      throw Exception('Error loading Rive file: $e');
    }
  },
);
