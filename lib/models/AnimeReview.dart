// To parse this JSON data, do
//
//     final animeSearchResults = animeSearchResultsFromJson(jsonString);

import 'dart:convert';

class AnimeReviewResponse {
  AnimeReviewResponse({
    required this.reviews,
  });

  List<Review> reviews;

  factory AnimeReviewResponse.fromRawJson(String str) => AnimeReviewResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AnimeReviewResponse.fromJson(Map<String, dynamic> json) => AnimeReviewResponse(
        reviews: List<Review>.from(json["data"].map((x) => Review.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(reviews.map((x) => x.toJson())),
      };
}

class Review {
  Review({
    required this.malId,
    required this.url,
    this.type,
    required this.date,
    required this.reviewer,
    required this.review,
  });

  int malId;
  String url;
  String? type;
  DateTime date;
  Reviewer reviewer;
  String review;

  // Helper getter for backwards compatibility
  String get content => review;

  factory Review.fromRawJson(String str) => Review.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Review.fromJson(Map<String, dynamic> json) => Review(
        malId: json["mal_id"],
        url: json["url"],
        type: json["type"],
        date: DateTime.parse(json["date"]),
        reviewer: Reviewer.fromJson(json["user"]),
        review: json["review"],
      );

  Map<String, dynamic> toJson() => {
        "mal_id": malId,
        "url": url,
        "type": type,
        "date": date.toIso8601String(),
        "user": reviewer.toJson(),
        "review": review,
      };
}

class Reviewer {
  Reviewer({
    required this.url,
    required this.username,
    this.images,
  });

  String url;
  String username;
  ReviewerImages? images;

  // Helper getter for backwards compatibility
  String get imageUrl => images?.jpg?.imageUrl ?? '';

  factory Reviewer.fromRawJson(String str) => Reviewer.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Reviewer.fromJson(Map<String, dynamic> json) => Reviewer(
        url: json["url"],
        username: json["username"],
        images: json["images"] != null ? ReviewerImages.fromJson(json["images"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "url": url,
        "username": username,
        "images": images?.toJson(),
      };
}

class ReviewerImages {
  ReviewerImages({
    this.jpg,
    this.webp,
  });

  ReviewerImageFormat? jpg;
  ReviewerImageFormat? webp;

  factory ReviewerImages.fromJson(Map<String, dynamic> json) => ReviewerImages(
        jpg: json["jpg"] != null ? ReviewerImageFormat.fromJson(json["jpg"]) : null,
        webp: json["webp"] != null ? ReviewerImageFormat.fromJson(json["webp"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "jpg": jpg?.toJson(),
        "webp": webp?.toJson(),
      };
}

class ReviewerImageFormat {
  ReviewerImageFormat({
    this.imageUrl,
  });

  String? imageUrl;

  factory ReviewerImageFormat.fromJson(Map<String, dynamic> json) => ReviewerImageFormat(
        imageUrl: json["image_url"],
      );

  Map<String, dynamic> toJson() => {
        "image_url": imageUrl,
      };
}
