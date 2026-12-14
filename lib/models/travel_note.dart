import 'dart:convert';

class TravelNote {
  final String id;
  final String title;
  final String waterfallId;
  final String waterfallName;
  final DateTime visitDate;
  final String description;

  TravelNote({
    required this.id,
    required this.title,
    required this.waterfallId,
    required this.waterfallName,
    required this.visitDate,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'waterfallId': waterfallId,
      'waterfallName': waterfallName,
      'visitDate': visitDate.toIso8601String(),
      'description': description,
    };
  }

  factory TravelNote.fromMap(Map<String, dynamic> map) {
    return TravelNote(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      waterfallId: map['waterfallId'] ?? '',
      waterfallName: map['waterfallName'] ?? '',
      visitDate: DateTime.parse(map['visitDate']),
      description: map['description'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());
  factory TravelNote.fromJson(String source) =>
      TravelNote.fromMap(json.decode(source));
}