class ServerModel {
  final String id;
  final String ownerId;
  final String name;
  final String imageUrl;
  final String createdAt;

  ServerModel({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.imageUrl,
    required this.createdAt,
  });

  factory ServerModel.fromJson(Map<String, dynamic> json) {
    final createdAtData = json["createdAt"];
    String createdAtStr = "";

    if (createdAtData != null) {
      if (createdAtData is Map<String, dynamic> &&
          createdAtData.containsKey("_seconds")) {
        // Firestore timestamp en JSON
        final seconds = createdAtData["_seconds"] as int;
        final nanoseconds = createdAtData["_nanoseconds"] as int? ?? 0;
        final dateTime = DateTime.fromMillisecondsSinceEpoch(
          seconds * 1000 + nanoseconds ~/ 1000000,
        );
        createdAtStr = dateTime.toIso8601String();
      } else if (createdAtData is String) {
        createdAtStr = createdAtData;
      }
    }

    return ServerModel(
      id: json["id"],
      ownerId: json["ownerId"],
      name: json["name"],
      imageUrl: json["imageUrl"] ?? "",
      createdAt: createdAtStr,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "ownerId": ownerId,
      "name": name,
      "imageUrl": imageUrl,
      "createdAt": createdAt,
    };
  }

  @override
  String toString() {
    return "Server(id: $id, ownerId: $ownerId, name: $name, imageUrl: $imageUrl, createdAt: $createdAt)";
  }
}
