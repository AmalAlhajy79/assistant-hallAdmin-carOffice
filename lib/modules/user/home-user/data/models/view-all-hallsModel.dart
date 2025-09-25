// نموذج بيانات الصالة
class ViewAllHallsModel {
  int? id;
  String? name;
  int? ownerId;
  int? capacity;
  String? location;
  String? contact;
  String? type;
  List<String>? events;
  String? hallImage;
  List<HallImage>? images;
  int? averageRating;

  ViewAllHallsModel({
    this.id,
    this.name,
    this.ownerId,
    this.capacity,
    this.location,
    this.contact,
    this.type,
    this.events,
    this.hallImage,
    this.images,
    this.averageRating,
  });

  factory ViewAllHallsModel.fromJson(Map<String, dynamic> json) {
    // معالجة الحقول التي قد تكون List أو String
    String? parseStringField(dynamic field) {
      if (field == null) return null;
      if (field is List) return field.join(", ");
      return field.toString();
    }

    List<String>? parseEvents(dynamic field) {
      if (field == null) return null;
      if (field is String) return field.split(',').map((e) => e.trim()).toList();
      if (field is List) return List<String>.from(field);
      return null;
    }

    int? parseAverageRating(dynamic field) {
      if (field == null) return null;
      if (field is String) return double.tryParse(field)?.toInt();
      if (field is double) return field.toInt();
      if (field is int) return field;
      return null;
    }

    // معالجة hall_image
    String? parseHallImage(dynamic field) {
      if (field == null) return null;
      if (field is List && field.isNotEmpty) return field[0];
      return field.toString();
    }

    List<HallImage>? parseImages(dynamic field) {
      if (field == null) return null;
      return List<HallImage>.from((field as List).map((x) => HallImage.fromJson(x)));
    }

    return ViewAllHallsModel(
      id: json["id"],
      name: json["name"],
      ownerId: json["owner_id"],
      capacity: json["capacity"],
      location: parseStringField(json["location"]),
      contact: parseStringField(json["contact"]),
      type: parseStringField(json["type"]),
      events: parseEvents(json["events"]),
      hallImage: parseHallImage(json["hall_image"]),
      images: parseImages(json["images"]),
      averageRating: parseAverageRating(json["reviews_avg_rating"]),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "owner_id": ownerId,
    "capacity": capacity,
    "location": location,
    "contact": contact,
    "type": type,
    "events": events,
    "hall_image": hallImage,
    "images": images?.map((x) => x.toJson()).toList(),
    "average_rating": averageRating,
  };
}

// نموذج بيانات صور الصالة
class HallImage {
  int? id;
  int? hallId;
  String? imagePath;

  HallImage({this.id, this.hallId, this.imagePath});

  factory HallImage.fromJson(Map<String, dynamic> json) => HallImage(
    id: json['id'],
    hallId: json['hall_id'],
    imagePath: json['image_path'],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "hall_id": hallId,
    "image_path": imagePath,
  };
}



//
// class ViewAllHallsModel {
//   int? id;
//   String? name;
//   int? ownerId;
//   int? capacity;
//   String? location;
//   String? contact;
//   String? type;
//   List<String>? events;
//   String? hallImage;
//   List<HallImage>? images;
//   int? averageRating;
//
//   ViewAllHallsModel({
//     this.id,
//     this.name,
//     this.ownerId,
//     this.capacity,
//     this.location,
//     this.contact,
//     this.type,
//     this.events,
//     this.hallImage,
//     this.images,
//     this.averageRating,
//   });
//   ViewAllHallsModel.fromJson(Map<String, dynamic> json) {
//     id = json["id"];
//     name = json["name"];
//     ownerId = json["owner_id"];
//     capacity = json["capacity"];
//     location = json["location"] is List
//         ? (json["location"] as List).join(", ")
//         : json["location"];
//     contact = json["contact"] is List
//         ? (json["contact"] as List).join(", ")
//         : json["contact"];
//     type = json["type"] is List
//         ? (json["type"] as List).join(", ")
//         : json["type"];
//
//     // معالجة events
//     if (json["events"] == null) {
//       events = null;
//     } else if (json["events"] is String) {
//       events = (json["events"] as String)
//           .split(',')
//           .map((e) => e.trim())
//           .toList();
//     } else if (json["events"] is List) {
//       events = List<String>.from(json["events"]);
//     }
//
//     // معالجة hall_image
//     if (json["hall_image"] is List) {
//       hallImage = (json["hall_image"] as List).isNotEmpty
//           ? json["hall_image"][0] // ناخذ أول صورة
//           : null;
//     } else {
//       hallImage = json["hall_image"];
//     }
//
//     // معالجة images
//     images = json["images"] == null
//         ? null
//         : List<HallImage>.from(json["images"].map((x) => HallImage.fromJson(x)));
//
//     // معالجة averageRating
//     averageRating = null;
//     if (json["reviews_avg_rating"] != null) {
//       if (json["reviews_avg_rating"] is String) {
//         averageRating = double.tryParse(json["reviews_avg_rating"])?.toInt();
//       } else if (json["reviews_avg_rating"] is double) {
//         averageRating = (json["reviews_avg_rating"] as double).toInt();
//       } else if (json["reviews_avg_rating"] is int) {
//         averageRating = json["reviews_avg_rating"];
//       }
//     }
//   }
//
//   // ViewAllHallsModel.fromJson(Map<String, dynamic> json) {
//   //   id = json["id"];
//   //   name = json["name"];
//   //   ownerId = json["owner_id"];
//   //   capacity = json["capacity"];
//   //   location = json["location"];
//   //   contact = json["contact"];
//   //   type = json["type"];
//   //
//   //   // ✅ معالجة مختلفة لحقل events حسب النوع
//   //   if (json["events"] == null) {
//   //     events = null;
//   //   } else if (json["events"] is String) {
//   //     events = (json["events"] as String)
//   //         .split(',')
//   //         .map((e) => e.trim())
//   //         .toList();
//   //   } else if (json["events"] is List) {
//   //     events = List<String>.from(json["events"]);
//   //   }
//   //
//   //   hallImage = json["hall_image"];
//   //   images = json["images"] == null
//   //       ? null
//   //       : List<HallImage>.from(json["images"].map((x) => HallImage.fromJson(x)));
//   //
//   //   averageRating = null;
//   //   if (json["reviews_avg_rating"] != null) {
//   //     if (json["reviews_avg_rating"] is String) {
//   //       averageRating = double.tryParse(json["reviews_avg_rating"])?.toInt();
//   //     } else if (json["reviews_avg_rating"] is double) {
//   //       averageRating = (json["reviews_avg_rating"] as double).toInt();
//   //     } else if (json["reviews_avg_rating"] is int) {
//   //       averageRating = json["reviews_avg_rating"];
//   //     }
//   //   }
//   //
//   //   // // ✅ التصحيح هنا أيضاً
//   //   // averageRating = json["reviews_avg_rating"] is double
//   //   //     ? (json["reviews_avg_rating"] as double).toInt()
//   //   //     : json["reviews_avg_rating"] as int?;
//   // }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> _data = <String, dynamic>{};
//     _data["id"] = id;
//     _data["name"] = name;
//     _data["owner_id"] = ownerId;
//     _data["capacity"] = capacity;
//     _data["location"] = location;
//     _data["contact"] = contact;
//     _data["type"] = type;
//     if (events != null) _data["events"] = events;
//     _data["hall_image"] = hallImage;
//     if (images != null) {
//       _data["images"] = images!.map((x) => x.toJson()).toList();
//     }
//     _data["average_rating"] = averageRating;
//     return _data;
//   }
// }
//
// class HallImage {
//   int? id;
//   int? hallId;
//   String? imagePath;
//
//   HallImage({this.id, this.hallId, this.imagePath});
//
//   factory HallImage.fromJson(Map<String, dynamic> json) {
//     return HallImage(
//       id: json['id'],
//       hallId: json['hall_id'],
//       imagePath: json['image_path'],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       "id": id,
//       "hall_id": hallId,
//       "image_path": imagePath,
//     };
//   }
// }
//
