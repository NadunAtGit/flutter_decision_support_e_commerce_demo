import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

class InteractionEvent {
  final String type;
  final DateTime timestamp;
  final Map<String, dynamic>? metadata;

  InteractionEvent(this.type, this.timestamp, this.metadata);

  Map<String, dynamic> toJson() => {
    "type": type,
    "timestamp": timestamp.toIso8601String(),
    "metadata": metadata,
  };
}

class InteractionTracker {
  static List<InteractionEvent> _buffer = [];

  /// Log an event
  static Future<void> logEvent(String type, [Map<String, dynamic>? metadata]) async {
    _buffer.add(InteractionEvent(type, DateTime.now(), metadata));

    if (kDebugMode) {
      // Debug: flush immediately to watch JSON updates
      await flushToJson(debug: true);
    } else if (_buffer.length >= 10) {
      // Production: flush every 10 events
      await flushToJson(debug: false);
    }
  }

  /// Write buffered events to local JSON file
  /// debug: if true, also write to Android Downloads folder for easy watching
  static Future<void> flushToJson({bool debug = false}) async {
    if (_buffer.isEmpty) return;

    try {
      // 1️⃣ App documents directory (normal usage)
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/events.json');

      List<Map<String, dynamic>> existingEvents = [];
      if (await file.exists()) {
        final content = await file.readAsString();
        if (content.isNotEmpty) {
          existingEvents = List<Map<String, dynamic>>.from(jsonDecode(content));
        }
      }

      final newEvents = _buffer.map((e) => e.toJson()).toList();
      existingEvents.addAll(newEvents);

      await file.writeAsString(jsonEncode(existingEvents), flush: true);

      // 2️⃣ Debug: Android Downloads folder (only works on Android)
      if (debug && Platform.isAndroid) {
        try {
          final externalDir = Directory('/storage/emulated/0/Download');
          if (!await externalDir.exists()) {
            await externalDir.create(recursive: true);
          }
          final debugFile = File('${externalDir.path}/events_debug.json');

          List<Map<String, dynamic>> existingDebugEvents = [];
          if (await debugFile.exists()) {
            final content = await debugFile.readAsString();
            if (content.isNotEmpty) {
              existingDebugEvents =
              List<Map<String, dynamic>>.from(jsonDecode(content));
            }
          }

          existingDebugEvents.addAll(newEvents);
          await debugFile.writeAsString(jsonEncode(existingDebugEvents), flush: true);
          print("Debug file saved to: ${debugFile.path}");
        } catch (e) {
          print("Error saving debug file: $e");
        }
      }

      print("Events saved to app folder: ${file.path}");
      _buffer.clear();
    } catch (e) {
      print("Error saving events: $e");
    }
  }
}