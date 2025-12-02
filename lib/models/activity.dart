class Activity {
  final String id; // unique ID
  final String title;
  final String description;
  final DateTime timestamp;
  final double latitude;
  final double longitude;
  final String localImagePath;

  Activity({
    required this.id,
    required this.title,
    required this.description,
    required this.timestamp,
    required this.latitude,
    required this.longitude,
    required this.localImagePath,
  });

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "timestamp": timestamp.toIso8601String(),
      "latitude": latitude,
      "longitude": longitude,
      "localImagePath": localImagePath,
    };
  }

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      id: json["id"],
      title: json["title"],
      description: json["description"],
      timestamp: DateTime.parse(json["timestamp"]),
      latitude: json["latitude"],
      longitude: json["longitude"],
      localImagePath: json["localImagePath"],
    );
  }
}
