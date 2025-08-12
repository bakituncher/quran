import 'dart:convert';

class Dream {
  final String id;
  final String description;
  final String type;
  final String interpretation;
  final DateTime timestamp;
  final bool isFavorite;

  Dream({
    required this.id,
    required this.description,
    required this.type,
    required this.interpretation,
    required this.timestamp,
    this.isFavorite = false,
  });

  Dream copyWith({
    String? id,
    String? description,
    String? type,
    String? interpretation,
    DateTime? timestamp,
    bool? isFavorite,
  }) {
    return Dream(
      id: id ?? this.id,
      description: description ?? this.description,
      type: type ?? this.type,
      interpretation: interpretation ?? this.interpretation,
      timestamp: timestamp ?? this.timestamp,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  String toJson() {
    final map = {
      'id': id,
      'description': description,
      'type': type,
      'interpretation': interpretation,
      'timestamp': timestamp.toIso8601String(),
      'isFavorite': isFavorite,
    };
    return jsonEncode(map);
  }

  factory Dream.fromJson(String jsonString) {
    final json = jsonDecode(jsonString) as Map<String, dynamic>;
    return Dream(
      id: json['id'],
      description: json['description'],
      type: json['type'],
      interpretation: json['interpretation'],
      timestamp: DateTime.parse(json['timestamp']),
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  String get formattedDate {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    
    if (difference.inDays == 0) {
      if (difference.inHours == 0) {
        return '${difference.inMinutes} dakika önce';
      }
      return '${difference.inHours} saat önce';
    } else if (difference.inDays == 1) {
      return 'Dün';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} gün önce';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }
}